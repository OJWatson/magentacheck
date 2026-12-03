#' Read the claims register
#'
#' Each claim has `id`, `section`, `claim`, `criterion` and a `test` that says how
#' it is measured. `status` may be set by hand to `open` (criterion met, something
#' material unresolved), in which case `note` is required.
#'
#' @param path Path to `claims.yml`.
#' @export
read_claims <- function(path = file.path(mc_root(), "claims.yml")) {
  cl <- yaml::read_yaml(path)
  if (!length(cl)) stop("empty register")
  for (c in cl) {
    miss <- setdiff(c("id", "section", "claim", "criterion", "test"), names(c))
    if (length(miss)) stop("claim ", c$id %||% "?", " lacks ", paste(miss, collapse = ", "))
    if (!c$test$type %in% TEST_TYPES) stop("claim ", c$id, ": unknown test type ", c$test$type)
    if (identical(c$status, "open") && is.null(c$note)) stop("claim ", c$id, " is open without a note")
  }
  ids <- vapply(cl, `[[`, "", "id")
  if (anyDuplicated(ids)) stop("duplicate ids: ", paste(ids[duplicated(ids)], collapse = ", "))
  names(cl) <- ids
  cl
}

TEST_TYPES <- c("ratio", "spread", "drift", "runtime", "pending")

#' Evaluate every claim for one magenta label against the bank
#'
#' @param candidate Label under `data/` of the magenta runs, e.g. `magenta-8a3e5ed`.
#' @param reference Label of the malariasimulation bank.
#' @param config Bank configuration compared against.
#' @return A data frame with one row per claim (`id, section, status, measured`), with
#'   the per-cell results for each claim in attribute `cells`.
#' @export
evaluate_claims <- function(candidate = latest_label("magenta"), reference = latest_label("ms"),
                            config = REFERENCE[["config"]], claims = read_claims()) {
  grid <- utils::read.csv(file.path(mc_root(), "grid.csv"), stringsAsFactors = FALSE)
  ref <- read_label(reference); ref <- ref[ref$config %in% config, ]
  runs_ref <- read_label(reference, "runs"); runs_ref <- runs_ref[runs_ref$config %in% config, ]
  dat <- list(grid = grid, cand = read_label(candidate), ref = ref,
              ts = read_label(candidate, "timeseries"),
              runs_cand = read_label(candidate, "runs"), runs_ref = runs_ref)
  res <- lapply(claims, evaluate_claim, dat = dat)
  out <- data.frame(id = names(claims),
                    section = vapply(claims, `[[`, "", "section"),
                    status = vapply(res, `[[`, "", "status"),
                    measured = vapply(res, `[[`, "", "measured"),
                    row.names = NULL)
  attr(out, "cells") <- lapply(res, `[[`, "cells")
  attr(out, "labels") <- c(candidate = candidate, reference = reference, config = config)
  out
}

#' Most recent label of a model under data/
#' @export
latest_label <- function(model = c("magenta", "ms")) {
  model <- match.arg(model)
  d <- list.dirs(file.path(mc_root(), "data"), recursive = FALSE, full.names = TRUE)
  d <- d[startsWith(basename(d), paste0(model, "-"))]
  if (!length(d)) stop("no ", model, " runs under data/")
  dates <- vapply(d, function(x) as.character(yaml::read_yaml(file.path(x, "meta.yml"))$date), "")
  basename(d[order(dates, decreasing = TRUE)][1])
}

claim_scenarios <- function(test, grid) {
  if (!is.null(test$scenarios)) return(test$scenarios)
  grid$scenario[grid$group %in% test$group]
}

pct <- function(x, digits = 1) sprintf(paste0("%+.", digits, "f%%"), 100 * x)

#' @rdname evaluate_claims
#' @param cl One claim.
#' @param dat Data list built by [evaluate_claims()].
#' @export
evaluate_claim <- function(cl, dat) {
  t <- cl$test
  if (t$type == "pending") return(list(status = "untested", measured = t$reason, cells = NULL))
  want <- claim_scenarios(t, dat$grid)
  have <- intersect(want, intersect(unique(dat$cand$scenario), unique(dat$ref$scenario)))
  if (!length(have)) {
    return(list(status = "untested", measured = "scenarios not yet run", cells = NULL))
  }
  cov <- if (length(have) < length(want)) sprintf(" (%d of %d scenarios run)", length(have), length(want)) else ""
  sel <- function(x) x[x$scenario %in% have & x$metric %in% t$metric &
                       (if (is.null(t$band)) x$band == "all" else x$band %in% t$band), ]
  r <- switch(t$type,
    ratio = {
      x <- compare_cells(sel(dat$cand), sel(dat$ref))
      if (!is.null(t$min_ref)) x <- x[x$mean_ref >= t$min_ref, ]
      x$ok <- agrees(x$d, x$se, t$tol)
      w <- which.max(abs(x$d))
      where <- paste(c(if (length(t$metric) > 1) x$metric[w], if (!is.null(t$band)) x$band[w], x$scenario[w]),
                     collapse = ", ")
      list(ok = all(x$ok), cells = x,
           measured = sprintf("%d of %d cells agree; largest %s (SE %.1f%%) at %s",
                              sum(x$ok), nrow(x), pct(x$d[w]), 100 * x$se[w], where))
    },
    spread = {
      x <- spread_ratio(compare_cells(sel(dat$cand), sel(dat$ref)))
      share <- mean(!x$inside)
      list(ok = share <= t$max_outside, cells = x,
           measured = sprintf("SD ratio %.2f to %.2f; outside the 95%% interval in %d of %d cells",
                              min(x$ratio), max(x$ratio), sum(!x$inside), nrow(x)))
    },
    drift = {
      x <- window_drift(dat$ts[dat$ts$scenario %in% have & dat$ts$metric %in% t$metric, ])
      x$ok <- abs(x$slope) <= t$tol + SE_K * x$se
      w <- which.max(abs(x$slope))
      list(ok = all(x$ok), cells = x,
           measured = sprintf("%d of %d cells flat; largest %+.2f%%/yr (%s, %s)",
                              sum(x$ok), nrow(x), x$slope[w], x$metric[w], x$scenario[w]))
    },
    runtime = {
      f <- function(r) stats::aggregate(r["elapsed_min"], r["scenario"], mean)
      x <- merge(f(dat$runs_cand[dat$runs_cand$scenario %in% have, ]),
                 f(dat$runs_ref[dat$runs_ref$scenario %in% have, ]), by = "scenario",
                 suffixes = c("_cand", "_ref"))
      x$ratio <- x$elapsed_min_cand / x$elapsed_min_ref
      x$ok <- x$ratio <= t$max_ratio
      list(ok = all(x$ok), cells = x,
           measured = sprintf("magenta takes %.2fx to %.2fx malariasimulation's time per run; %.0f to %.0f min",
                              min(x$ratio), max(x$ratio), min(x$elapsed_min_cand), max(x$elapsed_min_cand)))
    })
  status <- if (r$ok) "pass" else "fail"
  if (identical(cl$status, "open") && status == "pass") status <- "open"
  list(status = status, measured = paste0(r$measured, cov), cells = r$cells)
}
