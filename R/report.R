#' Render the scoreboard
#'
#' @param ev Output of [evaluate_claims()] for magenta as it is.
#' @param claims The register, from [read_claims()].
#' @param link_prefix Prefix for links to each claim's evidence section.
#' @param aligned Output of [evaluate_claims()] for magenta aligned with
#'   malariasimulation, or NULL.
#' @param self Output of [evaluate_claims()] for malariasimulation against itself
#'   (ms v ms), or NULL.
#' @export
scoreboard_md <- function(ev, claims = read_claims(), link_prefix = "articles/evidence.html", aligned = NULL,
                          self = NULL) {
  lb <- attr(ev, "labels")
  count <- function(e) {
    n <- table(factor(e$status, c("pass", "open", "fail", "inconclusive", "reported", "untested")))
    sprintf("%d pass, %d fail, %d inconclusive", n[["pass"]] + n[["open"]], n[["fail"]], n[["inconclusive"]])
  }
  head <- sprintf("magenta **%s** against malariasimulation **%s** (%s configuration, %s), %d claims: %s.",
                  sub("^magenta-", "", lb[["candidate"]]), sub("^ms-", "", lb[["reference"]]),
                  lb[["config"]], CONFIGS[[lb[["config"]]]], nrow(ev), count(ev))
  if (!is.null(aligned)) {
    head <- paste(head, sprintf("Aligned with malariasimulation (magenta **%s** with five biting groups and one infection draw per bitten person-day): %s.",
                                sub("-aligned$", "", sub("^magenta-", "", attr(aligned, "labels")[["candidate"]])), count(aligned)))
  }
  if (!is.null(self)) {
    head <- paste(head, sprintf("malariasimulation against itself (ms v ms, its odd replicates against its even ones): %s.", count(self)))
  }
  key <- paste("Each verdict has the pooled difference from malariasimulation over the claim's cells with its CI, and",
               "τ, the SD of the difference between cells beyond noise (for replicate-spread, the SD ratio less one).",
               "ms v ms is 5 replicates against 5, so it is a conservative yardstick of what noise alone gives.")
  col <- function(e) if (is.null(e)) rep("", nrow(ev)) else vapply(match(ev$id, e$id), function(j) verdict_cell(e, j), "")
  m <- col(ev); al <- col(aligned); ss <- col(self)
  rows <- vapply(seq_len(nrow(ev)), function(i) {
    cl <- claims[[ev$id[i]]]
    sprintf("| %s | %s | %s | [%s](%s#%s) | %s | %s |", m[i], al[i], ss[i], ev$id[i], link_prefix, ev$id[i],
            md_cell(cl$criterion), md_cell(ev$measured[i]))
  }, "")
  c(head, "", key, "", "| magenta | aligned | ms v ms | Claim | Criterion | Measured (magenta) |",
    "|---|---|---|---|---|---|", rows)
}

verdict_md <- function(status, underpowered = FALSE) {
  v <- c(pass = "pass", open = "open", fail = "**FAIL**", inconclusive = "inconclusive", reported = "reported",
         untested = "untested")[[status]]
  if (isTRUE(underpowered)) paste(v, "(underpowered)") else v
}

# verdict, pooled difference with its CI, and tau of one claim
verdict_cell <- function(e, i) {
  v <- verdict_md(e$status[i], e$underpowered[i])
  if (is.finite(e$d[i])) v <- paste0(v, sprintf("<br>%+.1f%% [%+.1f, %+.1f]", 100 * e$d[i], 100 * e$d_lo[i], 100 * e$d_hi[i]))
  if (is.finite(e$tau[i])) v <- paste0(v, sprintf(" τ %.1f%%", 100 * e$tau[i]))
  v
}

md_cell <- function(x) gsub("\\|", "\\\\|", gsub("\n", " ", trimws(x)))

#' Replace a generated block in a file
#'
#' Replaces the lines between `<!-- BEGIN name -->` and `<!-- END name -->`.
#'
#' @return TRUE if the file changed (or would change, with `write = FALSE`).
#' @export
replace_block <- function(path, name, lines, write = TRUE) {
  x <- readLines(path)
  b <- grep(sprintf("<!-- BEGIN %s -->", name), x, fixed = TRUE)
  e <- grep(sprintf("<!-- END %s -->", name), x, fixed = TRUE)
  if (length(b) != 1 || length(e) != 1 || e < b) stop("no single ", name, " block in ", path)
  y <- c(x[seq_len(b)], lines, x[e:length(x)])
  changed <- !identical(x, y)
  if (changed && write) writeLines(y, path)
  changed
}

#' Evidence section for one claim
#'
#' @param id Claim id.
#' @export
claim_md <- function(ev, claims, id, aligned = NULL, self = NULL) {
  cl <- claims[[id]]
  line <- function(e, who) {
    j <- match(id, e$id)
    sprintf("*%s:* %s. %s.  ", who, verdict_md(e$status[j], e$underpowered[j]), e$measured[j])
  }
  out <- c("", sprintf("### %s {#%s}", id, id), "", cl$claim, "",
           sprintf("*Criterion:* %s.  ", cl$criterion), line(ev, "magenta"),
           if (!is.null(aligned)) line(aligned, "magenta aligned"),
           if (!is.null(self)) line(self, "ms v ms"))
  if (!is.null(cl$note)) out <- c(out, "", trimws(cl$note))
  c(out, "")
}

#' Labels of the four runs on the site
#'
#' magenta as it is, magenta aligned with malariasimulation, the malariasimulation
#' bank in the reference configuration, and fleet. Missing runs are NA.
#' @export
site_labels <- function() {
  c(candidate = latest_label("magenta"), aligned = latest_label("magenta", "aligned", FALSE),
    reference = latest_label("ms"), config = REFERENCE[["config"]], fleet = latest_label("fleet", must = FALSE))
}

#' Stored values of the four runs
#'
#' @param labels Output of [site_labels()].
#' @param what "reps" or "timeseries".
#' @return Rows of `read_label()` with `who`: magenta, magenta aligned,
#'   malariasimulation or fleet.
#' @export
model_rows <- function(labels = site_labels(), what = "reps") {
  key <- paste(c(labels, what), collapse = " ")
  if (!is.null(ROWS_CACHE[[key]])) return(ROWS_CACHE[[key]])
  rd <- function(l) if (!is.na(l)) tryCatch(read_label(l, what), warning = function(e) NULL)
  keep <- c("scenario", "rep", "year", "metric", "band", "value")
  one <- function(x, who) if (!is.null(x) && nrow(x)) data.frame(x[intersect(keep, names(x))], who = who)
  m <- rd(labels[["candidate"]]); a <- rd(labels[["aligned"]]); r <- rd(labels[["reference"]])
  x <- rbind(one(m[magenta_config(m) == "default", ], "magenta"),
        if (!is.null(a)) one(a[magenta_config(a) == "aligned", ], "magenta aligned"),
        one(r[r$config %in% labels[["config"]], ], "malariasimulation"),
        one(rd(labels[["fleet"]]), "fleet"))
  ROWS_CACHE[[key]] <- x
  x
}

ROWS_CACHE <- new.env()

#' Plot the cells behind an equivalence claim
#'
#' The relative difference from malariasimulation of magenta, and of magenta aligned
#' with malariasimulation, against EIR with their confidence intervals, faceted by
#' metric, age band and setting. The dashed lines are the claim's tolerance, and short
#' grey ticks a cell's own tolerance where it is widened to malariasimulation's
#' replicate SD. Filled points are equivalent, open points undecided and crosses
#' different.
#'
#' @param cells Cells of one claim, from `attr(ev, "cells")[[id]]`.
#' @param tol The claim's tolerance.
#' @param aligned The same claim's cells for magenta aligned, or NULL.
#' @export
plot_cells <- function(cells, tol, aligned = NULL, grid = utils::read.csv(file.path(mc_root(), "grid.csv"))) {
  cells <- rbind(cbind(cells, who = "magenta"), if (!is.null(aligned)) cbind(aligned, who = "magenta aligned"))
  cells$EIR <- grid$EIR[match(cells$scenario, grid$scenario)]
  cells$setting <- sub("^eir[0-9.]+_?", "", cells$scenario)
  lab <- paste(cells$metric, if (length(unique(cells$band)) > 1) cells$band,
               if (any(cells$setting != "")) cells$setting)
  cells$facet <- factor(lab, unique(lab[order(match(cells$band, c("all", BANDS)))]))
  dodge <- ggplot2::position_dodge(width = 0.12)
  ggplot2::ggplot(cells, ggplot2::aes(.data$EIR, 100 * .data$d, colour = .data$who, group = .data$who)) +
    ggplot2::geom_hline(yintercept = 0, colour = "grey50") +
    ggplot2::geom_hline(yintercept = c(-100, 100) * tol, colour = "grey40", linetype = "dashed") +
    tol_ticks(cells) +
    ggplot2::geom_linerange(ggplot2::aes(ymin = 100 * .data$ci_lo, ymax = 100 * .data$ci_hi), position = dodge) +
    ggplot2::geom_point(ggplot2::aes(shape = .data$verdict), fill = "white", size = 1.6, position = dodge) +
    ggplot2::scale_shape_manual(values = c(equivalent = 16, undecided = 21, different = 4), name = NULL) +
    ggplot2::scale_colour_manual(values = MODEL_COLOURS, name = NULL) +
    ggplot2::scale_x_log10(breaks = sort(unique(cells$EIR)), labels = as.character) +
    ggplot2::facet_wrap(~facet, ncol = min(4, length(unique(cells$facet)))) +
    ggplot2::labs(x = "EIR", y = "Difference from malariasimulation (%)") +
    ggplot2::theme_bw(base_size = 10) + ggplot2::theme(legend.position = "bottom")
}

# short ticks at +/- each widened cell's tolerance, spanning the dodged points
tol_ticks <- function(cells) {
  w <- unique(cells[cells$widened, intersect(c("facet", "EIR", "tol_cell"), names(cells)), drop = FALSE])
  if (!nrow(w)) return(NULL)
  w <- rbind(cbind(w, y = 100 * w$tol_cell), cbind(w, y = -100 * w$tol_cell))
  ggplot2::geom_segment(data = w, ggplot2::aes(x = .data$EIR / 10^0.1, xend = .data$EIR * 10^0.1,
                                               y = .data$y, yend = .data$y),
                        inherit.aes = FALSE, colour = "grey40", linewidth = 0.6)
}

#' Plot realised against requested EIR
#'
#' Each run's realised EIR as a percentage above or below the requested EIR, with its
#' confidence interval, in the transmission scenarios. The dashed lines are the
#' claim's tolerance, and short grey ticks a scenario's own tolerance where it is
#' widened to malariasimulation's replicate SD; open points are not shown to be on
#' target.
#'
#' @param cells Cells of an EIR target claim.
#' @param tol The claim's tolerance.
#' @param aligned The same claim's cells for magenta aligned, or NULL.
#' @export
plot_target <- function(cells, tol, aligned = NULL, grid = utils::read.csv(file.path(mc_root(), "grid.csv"))) {
  cells$who <- ifelse(cells$model == "magenta", "magenta", "malariasimulation")
  if (!is.null(aligned)) cells <- rbind(cells, cbind(aligned[aligned$model == "magenta", names(aligned) != "who"], who = "magenta aligned"))
  cells <- cells[cells$scenario %in% grid$scenario[grid$group == "transmission"], ]
  cells$EIR <- grid$EIR[match(cells$scenario, grid$scenario)]
  cells$on <- cells$verdict == "equivalent"
  dodge <- ggplot2::position_dodge(width = 0.15)
  ggplot2::ggplot(cells, ggplot2::aes(.data$EIR, 100 * .data$d, colour = .data$who, group = .data$who)) +
    ggplot2::geom_hline(yintercept = 0, colour = "grey50") +
    ggplot2::geom_hline(yintercept = c(-100, 100) * tol, colour = "grey40", linetype = "dashed") +
    tol_ticks(cells) +
    ggplot2::geom_linerange(ggplot2::aes(ymin = 100 * .data$ci_lo, ymax = 100 * .data$ci_hi), position = dodge) +
    ggplot2::geom_point(ggplot2::aes(shape = .data$on), fill = "white", size = 2, position = dodge) +
    ggplot2::scale_shape_manual(values = c("TRUE" = 16, "FALSE" = 21), labels = c("TRUE" = "on target", "FALSE" = "not shown on target"), name = NULL) +
    ggplot2::scale_colour_manual(values = MODEL_COLOURS, name = NULL) +
    ggplot2::scale_x_log10(breaks = sort(unique(cells$EIR)), labels = as.character) +
    ggplot2::labs(x = "Requested EIR", y = "Realised vs requested EIR (%)") +
    ggplot2::theme_bw(base_size = 10) + ggplot2::theme(legend.position = "bottom", legend.box = "vertical")
}

#' Plot the values behind a claim in the four runs
#'
#' The value of each metric against EIR: one point per replicate and a line through
#' the means (fleet is deterministic, so a line only).
#'
#' @param labels Output of [site_labels()].
#' @param test The claim's `test`.
#' @export
plot_values <- function(labels, test, grid = utils::read.csv(file.path(mc_root(), "grid.csv"))) {
  sc <- claim_scenarios(test, grid)
  x <- model_rows(labels)
  x <- x[x$scenario %in% sc & x$metric %in% test$metric &
         (if (is.null(test$band)) x$band == "all" else x$band %in% test$band), ]
  if (!nrow(x)) return(NULL)
  x$EIR <- grid$EIR[match(x$scenario, grid$scenario)]
  x$setting <- sub("^eir[0-9.]+_?", "", x$scenario)
  lab <- paste(x$metric, if (!is.null(test$band)) x$band, if (any(x$setting != "")) x$setting)
  x$facet <- factor(lab, unique(lab[order(match(x$band, c("all", BANDS)), match(x$metric, test$metric))]))
  m <- stats::aggregate(x["value"], x[c("who", "facet", "EIR")], mean)
  ggplot2::ggplot(x, ggplot2::aes(.data$EIR, .data$value, colour = .data$who)) +
    ggplot2::geom_point(data = x[x$who != "fleet", ], size = 0.5, alpha = 0.3) +
    ggplot2::geom_line(data = m) +
    ggplot2::scale_colour_manual(values = MODEL_COLOURS, name = NULL) +
    ggplot2::scale_x_log10(breaks = sort(unique(x$EIR)), labels = as.character) +
    ggplot2::facet_wrap(~facet, scales = "free_y", ncol = min(4, length(unique(x$facet)))) +
    ggplot2::labs(x = "EIR", y = NULL) +
    ggplot2::theme_bw(base_size = 10) + ggplot2::theme(legend.position = "bottom")
}

#' Plot whole-population metrics through time in the four runs
#'
#' The mean over replicates for each 73-day period, for the claims that list
#' `series` in their test.
#'
#' @param labels Output of [site_labels()].
#' @param scenarios,metrics Scenarios and whole-population metrics to draw.
#' @export
plot_series <- function(labels, scenarios, metrics) {
  x <- model_rows(labels, "timeseries")
  x <- x[x$scenario %in% scenarios & x$metric %in% metrics, ]
  x <- stats::aggregate(x["value"], x[c("who", "scenario", "metric", "year")], mean)
  x$scenario <- factor(x$scenario, intersect(scenarios, x$scenario))
  ggplot2::ggplot(x, ggplot2::aes(.data$year, .data$value, colour = .data$who)) +
    ggplot2::geom_line() +
    ggplot2::scale_colour_manual(values = MODEL_COLOURS, name = NULL) +
    ggplot2::facet_wrap(~ metric + scenario, scales = "free_y", nrow = length(unique(x$metric))) +
    ggplot2::labs(x = "Year", y = NULL) +
    ggplot2::theme_bw(base_size = 10) + ggplot2::theme(legend.position = "bottom")
}

#' Reductions after an intervention in the four runs
#'
#' @param test A `report` claim's test.
#' @return One row per scenario and metric, one column per run, in %.
#' @export
reduction_table <- function(labels, test, grid = utils::read.csv(file.path(mc_root(), "grid.csv"))) {
  x <- model_rows(labels, "timeseries")
  x <- x[x$scenario %in% claim_scenarios(test, grid) & x$metric %in% test$metric, ]
  r <- do.call(rbind, lapply(split(x, x$who), function(d) cbind(reduction(d, test$pre, test$post), who = d$who[1])))
  w <- stats::reshape(r, idvar = c("scenario", "metric"), timevar = "who", direction = "wide")
  out <- data.frame(Scenario = w$scenario, Metric = w$metric)
  for (k in intersect(names(MODEL_COLOURS), r$who)) out[[k]] <- sprintf("%.0f%%", 100 * w[[paste0("reduction.", k)]])
  out[order(out$Scenario, out$Metric), ]
}

#' Write the scoreboard
#'
#' Evaluates the register for magenta as it is, for magenta aligned with
#' malariasimulation and for malariasimulation against itself (ms v ms) against the
#' bank, and writes `report/scoreboard.csv` and the scoreboard block in `README.md`.
#'
#' @param check If TRUE, writes nothing and stops if either file is stale.
#' @return The evaluated claims, invisibly.
#' @export
write_scoreboard <- function(check = FALSE, root = mc_root()) {
  lb <- site_labels()
  ev <- evaluate_claims(candidate = lb[["candidate"]])
  al <- if (!is.na(lb[["aligned"]])) evaluate_claims(candidate = lb[["aligned"]], candidate_config = "aligned")
  ss <- evaluate_claims(candidate = lb[["reference"]])
  cols <- function(e, prefix) {
    x <- e[c("status", "d", "d_lo", "d_hi", "tau", "underpowered", "measured")]
    x[c("d", "d_lo", "d_hi", "tau")] <- lapply(x[c("d", "d_lo", "d_hi", "tau")], round, 5)
    names(x) <- paste0(prefix, names(x))
    x
  }
  sb <- cbind(candidate = lb[["candidate"]], reference = lb[["reference"]], config = lb[["config"]],
              ev[c("id", "section")], cols(ev, ""))
  if (!is.null(al)) sb <- cbind(sb, aligned = lb[["aligned"]], cols(al, "aligned_"))
  sb <- cbind(sb, cols(ss, "msms_"))
  f <- file.path(root, "report", "scoreboard.csv")
  old <- if (file.exists(f)) utils::read.csv(f, stringsAsFactors = FALSE) else NULL
  stale_csv <- !isTRUE(all.equal(old, sb, check.attributes = FALSE))
  stale_readme <- replace_block(file.path(root, "README.md"), "scoreboard",
                                scoreboard_md(ev, link_prefix = EVIDENCE_URL, aligned = al, self = ss), write = !check)
  if (!check && stale_csv) utils::write.csv(sb, f, row.names = FALSE)
  for (i in seq_len(nrow(ev))) cat(sprintf("%-13s %-13s %-13s %-20s %s\n", toupper(ev$status[i]),
                                           if (is.null(al)) "" else toupper(al$status[i]), toupper(ss$status[i]),
                                           ev$id[i], ev$measured[i]))
  if (check && (stale_csv || stale_readme)) {
    stop("stale: ", paste(c("report/scoreboard.csv", "README.md")[c(stale_csv, stale_readme)], collapse = ", "))
  }
  invisible(ev)
}

EVIDENCE_URL <- "https://ojwatson.github.io/magentacheck/articles/evidence.html"
