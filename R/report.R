#' Render the scoreboard
#'
#' The totals for each run, then a table with one row per claim: its criterion in
#' short, and for magenta, magenta aligned and ms v ms the verdict with the pooled
#' difference from malariasimulation under it.
#'
#' @param ev Output of [evaluate_claims()] for magenta as it is.
#' @param claims The register, from [read_claims()].
#' @param link_prefix Prefix for links to each claim's evidence section.
#' @param aligned Output of [evaluate_claims()] for magenta aligned with
#'   malariasimulation, or NULL.
#' @param self Output of [evaluate_claims()] for malariasimulation against itself
#'   (ms v ms), or NULL.
#' @param criterion If TRUE, a column with each claim's criterion in short.
#' @export
scoreboard_md <- function(ev, claims = read_claims(), link_prefix = "articles/evidence.html", aligned = NULL,
                          self = NULL, criterion = TRUE) {
  lb <- attr(ev, "labels")
  sha <- function(e) label_words(attr(e, "labels")[["candidate"]], function(x) sub("-aligned$", "", sub("^magenta-", "", x)))
  ref <- lb[["reference"]]
  head <- sprintf("%d claims against malariasimulation %s (%s configuration, %s%s):", nrow(ev),
                  sub("^ms-", "", ref[1]), lb[["config"]], CONFIGS[[lb[["config"]]]],
                  paste(vapply(ref[-1], function(x) sprintf("; %s from %s", label_groups_text(x), x), ""), collapse = ""))
  tot <- c(sprintf("- **magenta** %s: %s", sha(ev), count_md(ev)),
           if (!is.null(aligned)) sprintf("- **magenta aligned** %s: %s", sha(aligned), count_md(aligned)),
           if (!is.null(self)) sprintf("- **ms v ms**, malariasimulation's odd replicates against its even ones: %s",
                                       count_md(self)))
  col <- function(e) if (is.null(e)) rep("", nrow(ev)) else vapply(match(ev$id, e$id), function(j) verdict_cell(e, j), "")
  m <- col(ev); al <- col(aligned); ss <- col(self)
  row <- function(...) paste0("| ", paste(c(...), collapse = " | "), " |")
  rows <- character()
  for (i in seq_len(nrow(ev))) {
    if (i == 1 || ev$section[i] != ev$section[i - 1]) {
      rows <- c(rows, row(sprintf("**%s**", ev$section[i]), rep("", 3 + criterion)))
    }
    rows <- c(rows, row(sprintf("[%s](%s#%s)", ev$id[i], link_prefix, ev$id[i]),
                        if (criterion) criterion_short(claims[[ev$id[i]]]$test, attr(ev, "cells")[[ev$id[i]]]),
                        m[i], al[i], ss[i]))
  }
  c(head, "", tot, "", row("Claim", if (criterion) "Criterion", "magenta", "aligned", "ms v ms"),
    row(rep(":--", 4 + criterion)), rows)
}

# a label set in words: the first label, then each later one with the groups it holds
label_words <- function(l, short = identity) {
  paste(c(short(l[1]), vapply(l[-1], function(x) sprintf("%s %s", label_groups_text(x), short(x)), "")),
        collapse = ", ")
}

label_groups_text <- function(l) paste(label_groups(l), collapse = " and ")

# the label of a set a claim's scenarios come from: the last one holding any of them
claim_label <- function(l, scenarios) {
  for (x in rev(l[-1])) if (any(scenarios %in% label_scenarios(x))) return(x)
  l[1]
}

count_md <- function(e) {
  n <- table(factor(e$status, c("pass", "open", "fail", "inconclusive", "reported", "untested")))
  x <- c(sprintf("%d pass%s", n[["pass"]] + n[["open"]], if (n[["open"]]) sprintf(" (%d open)", n[["open"]]) else ""),
         sprintf("%d fail", n[["fail"]]), sprintf("%d inconclusive", n[["inconclusive"]]),
         if (n[["reported"]]) sprintf("%d reported", n[["reported"]]),
         if (n[["untested"]]) sprintf("%d untested", n[["untested"]]))
  paste(x, collapse = ", ")
}

# a verdict as a pill: the class is for the site's CSS, the word reads anywhere
verdict_html <- function(status) sprintf('<span class="verdict %s">%s</span>', status, status)

# a verdict with the pooled difference (or the SD or time ratio) under it
verdict_cell <- function(e, i) {
  d <- pooled_short(e, i)
  if (isTRUE(e$underpowered[i])) d <- paste(d, "underpowered")
  paste0(verdict_html(e$status[i]), if (nzchar(d)) sprintf('<br><span class="pooled">%s</span>', d))
}

pooled_short <- function(e, i) {
  x <- attr(e, "cells")[[e$id[i]]]
  if (!is.null(x$ok)) return(sprintf("%.2f–%.2f×", min(x$ratio), max(x$ratio)))
  if (!is.finite(e$d[i])) return("")
  if (!is.null(x$inside)) return(sprintf("SD ×%.2f", 1 + e$d[i]))
  if (isTRUE(x$points[1])) return(fmt_pts(e$d[i]))
  fmt_pct(e$d[i])
}

# a percentage with its sign and a true minus
fmt_pct <- function(x, digits = 1) gsub("-", "−", sprintf(paste0("%+.", digits, "f%%"), 100 * x))
# a difference of two percentages, in percentage points
fmt_pts <- function(x, digits = 1) gsub("-", "−", sprintf(paste0("%+.", digits, "f pts"), 100 * x))

criterion_short <- function(t, cells = NULL) {
  n <- if (!is.null(cells)) sprintf(", %d cells", if (is.null(cells$model)) nrow(cells) else sum(cells$model == "magenta")) else ""
  switch(t$type,
         target = sprintf("within %g%% of the request%s", 100 * t$tol, n),
         equivalence = sprintf("within %g%%%s", 100 * t$tol, n),
         reduction = sprintf("reduction within %g points%s", 100 * t$tol, n),
         drift = sprintf("change within %g%%%s", 100 * t$tol, n),
         spread = sprintf("SD ratio %g to %g%s", t$bounds[[1]], t$bounds[[2]], n),
         runtime = sprintf("at most %g× malariasimulation's time", t$max_ratio),
         report = "reported, not tested",
         pending = "not yet testable")
}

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
#' The verdicts, the claim, its criterion, a one-line measurement for magenta and
#' magenta aligned, the figure, any note, and the cell counts behind each verdict
#' folded away.
#'
#' @param id Claim id.
#' @param figure Path of the claim's figure, or NULL.
#' @export
claim_md <- function(ev, claims, id, aligned = NULL, self = NULL, figure = NULL) {
  cl <- claims[[id]]
  i <- match(id, ev$id)
  pill <- function(e, who, cls = "run") {
    if (!is.null(e)) sprintf('<span class="%s">%s %s</span>', cls, who, verdict_html(e$status[match(id, e$id)]))
  }
  runs <- list(magenta = ev, aligned = aligned, "ms v ms" = self)
  runs <- runs[!vapply(runs, is.null, TRUE)]
  measured <- if (ev$status[i] == "untested") ev$measured[i] else
    paste(c(measured_short(ev, id, "magenta"), if (!is.null(aligned)) measured_short(aligned, id, "aligned")),
          collapse = "; ")
  meta <- c(cl$test$type, criterion_short(cl$test, attr(ev, "cells")[[id]]),
            if (!is.null(self) && nzchar(pooled_short(self, match(id, self$id)))) {
              paste("ms v ms", pooled_short(self, match(id, self$id)))
            }, runs_text(list(magenta = ev, aligned = aligned), cl))
  alt <- gsub('"', "&quot;", cl$claim, fixed = TRUE)
  c("", sprintf("### `%s` {#%s}", id, id), "",
    sprintf('<p class="verdicts">%s</p>', paste(c(pill(ev, "magenta"), pill(aligned, "aligned"),
                                                  pill(self, "ms v ms", "run msms")), collapse = " ")),
    "", trimws(cl$claim), "",
    sprintf("**Criterion:** %s.  ", trimws(cl$criterion)),
    sprintf("**Measured:** %s.", measured), "",
    sprintf('<p class="claim-meta">%s</p>', paste(meta, collapse = " &middot; ")), "",
    if (!is.null(figure)) c(sprintf('<a href="%s"><img src="%s" class="claim-fig" alt="%s"></a>', figure, figure, alt), ""),
    if (!is.null(cl$note)) c(paste("**Note.**", trimws(cl$note)), ""),
    cells_html(runs, id, cl$test$tol))
}

# the runs a claim uses, when some come from a label holding only some groups
runs_text <- function(runs, cl) {
  sc <- claim_scenarios(cl$test, utils::read.csv(file.path(mc_root(), "grid.csv")))
  runs <- runs[!vapply(runs, is.null, TRUE)]
  lb <- c(lapply(runs, function(e) attr(e, "labels")[["candidate"]]),
          list(malariasimulation = attr(runs[[1]], "labels")[["reference"]]))
  used <- vapply(lb, claim_label, "", scenarios = sc)
  if (identical(unname(used), unname(vapply(lb, `[`, "", 1)))) return(NULL)
  paste("runs:", paste(names(used), sub("-aligned$", "", sub("^magenta-", "", used)), collapse = ", "))
}

# the cell counts behind each run's verdict, folded away
cells_html <- function(runs, id, tol) {
  one <- function(e) {
    x <- attr(e, "cells")[[id]]
    if (is.null(x$verdict)) return(NULL)
    if (!is.null(x$model)) x <- x[x$model == "magenta", ]
    out <- sum(x$verdict == "different")
    adj <- claim_verdict(x, tol, eq_params()$level)$n_diff_adj
    band <- regmatches(e$measured[match(id, e$id)],
                       regexec("band in ([0-9]+)% of cells, a malariasimulation run in ([0-9]+)%", e$measured[match(id, e$id)]))[[1]]
    c(nrow(x), sum(x$verdict == "equivalent"), sum(x$verdict == "undecided"), sprintf("%d (%d)", out, adj),
      sum(x$widened), if (length(band)) sprintf("%s%% (%s%%)", band[2], band[3]) else "")
  }
  rows <- lapply(runs, one)
  rows <- rows[!vapply(rows, is.null, TRUE)]
  if (!length(rows)) return(NULL)
  td <- function(x, tag = "td") paste0("<", tag, ">", x, "</", tag, ">", collapse = "")
  c("<details><summary>Cell counts</summary>",
    "<table class=\"cells\">",
    paste0("<tr>", td(c("", "cells", "equivalent", "undecided", "different (Bonferroni)", "tolerance widened",
                         "a run outside ms's band (an ms run)"), "th"), "</tr>"),
    vapply(names(rows), function(k) paste0("<tr>", td(c(k, rows[[k]])), "</tr>"), ""),
    "</table></details>", "")
}

# one line for one run: the pooled difference with its CI and tau, and the cell
# furthest from malariasimulation
measured_short <- function(e, id, who) {
  i <- match(id, e$id)
  x <- attr(e, "cells")[[id]]
  if (!is.null(x$ok)) {
    return(sprintf("%s %.2f× to %.2f× malariasimulation's time (%.0f to %.0f min a run)", who, min(x$ratio),
                   max(x$ratio), min(x$elapsed_min_cand), max(x$elapsed_min_cand)))
  }
  if (!is.null(x$inside)) {
    return(sprintf("%s SD ratio %.2f (%.2f to %.2f), cells %.2f to %.2f, %d of %d outside their 95%% interval", who,
                   1 + e$d[i], 1 + e$d_lo[i], 1 + e$d_hi[i], min(x$ratio), max(x$ratio), sum(!x$inside), nrow(x)))
  }
  if (!is.null(x$model)) x <- x[x$model == "magenta", ]
  w <- which.max(abs(x$d))
  f <- if (isTRUE(x$points[1])) fmt_pts else fmt_pct
  sprintf("%s %s (%s to %s), τ %s, largest %s at %s", who, f(e$d[i]), f(e$d_lo[i]), f(e$d_hi[i]),
          sub("^\\+", "", f(e$tau[i])), f(x$d[w]), cell_label(x[w, ], length(unique(x$metric)) > 1))
}

# where a cell is: metric (when a claim has several), age band, EIR and setting
cell_label <- function(x, metric = FALSE, grid = utils::read.csv(file.path(mc_root(), "grid.csv"))) {
  set <- SETTING_LABELS[sub("^eir[0-9.]+_?", "", x$scenario)]
  paste(c(if (metric) metric_label(x$metric), if (isTRUE(x$band %in% BANDS)) paste("age", x$band),
          sprintf("EIR %g", grid$EIR[match(x$scenario, grid$scenario)]), if (!is.na(set)) set), collapse = ", ")
}

metric_label <- function(m) ifelse(m %in% names(METRIC_LABELS), METRIC_LABELS[m], m)

METRIC_LABELS <- c(realised_eir = "realised EIR", kappa = "infectivity to mosquitoes (κ)",
                   m = "mosquito density (m)", z = "sporozoite rate (z)", pfpr_2_10 = "PfPR 2–10",
                   clin_all = "clinical incidence", clin_u5 = "clinical incidence, under 5",
                   sev_all = "severe incidence", sev_u5 = "severe incidence, under 5",
                   inf_all = "new infections", treated_all = "treated", prev_micro = "microscopy prevalence",
                   inf_age = "new infections", clin_age = "clinical incidence", sev_age = "severe incidence",
                   S = "S", D = "D", A = "A", U = "U", T = "T", age_share = "share of the population",
                   IB = "IB", ICA = "ICA", ICM = "ICM", ID = "ID", IVA = "IVA", IVM = "IVM",
                   b_inf = "b", phi_clin = "φ", theta_sev = "θ", q_det = "q")

SETTING_LABELS <- c(ft0 = "no treatment", ft80 = "80% treated", fleetcheck = "fleetcheck season",
                    sahel = "Sahelian season", ftstep = "treatment 40% to 80%", n1e4 = "10,000 people",
                    itn = "nets", irs = "spraying", itn_irs = "nets and spraying")

#' Labels of the four runs on the site
#'
#' magenta as it is, magenta aligned with malariasimulation, the malariasimulation
#' bank in the reference configuration, and fleet, each as [latest_label()] gives
#' them. Missing runs are NA.
#' @export
site_labels <- function() {
  list(candidate = latest_label("magenta"), aligned = latest_label("magenta", "aligned", FALSE),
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
  key <- paste(c(unlist(labels), what), collapse = " ")
  if (!is.null(ROWS_CACHE[[key]])) return(ROWS_CACHE[[key]])
  rd <- function(l) if (!anyNA(l)) tryCatch(read_label(l, what), warning = function(e) NULL)
  keep <- c("scenario", "rep", "year", "metric", "band", "value")
  one <- function(x, who) if (!is.null(x) && nrow(x)) data.frame(x[intersect(keep, names(x))], who = who)
  m <- rd(labels[["candidate"]]); a <- rd(labels[["aligned"]]); r <- rd(labels[["reference"]]); fl <- rd(labels[["fleet"]])
  x <- rbind(one(m[magenta_config(m) == "default", ], "magenta"),
        if (!is.null(a)) one(a[magenta_config(a) == "aligned", ], "magenta aligned"),
        one(r[r$config %in% labels[["config"]], ], "malariasimulation"),
        # fleet was run from the bank's set-up; groups the bank has rerun since are left out
        if (!is.null(fl)) one(fl[!fl$scenario %in% unlist(lapply(labels[["reference"]][-1], label_scenarios)), ], "fleet"))
  ROWS_CACHE[[key]] <- x
  x
}

ROWS_CACHE <- new.env()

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
  al <- if (!anyNA(lb[["aligned"]])) evaluate_claims(candidate = lb[["aligned"]], candidate_config = "aligned")
  ss <- evaluate_claims(candidate = lb[["reference"]])
  cols <- function(e, prefix) {
    x <- e[c("status", "d", "d_lo", "d_hi", "tau", "underpowered", "measured")]
    x[c("d", "d_lo", "d_hi", "tau")] <- lapply(x[c("d", "d_lo", "d_hi", "tau")], round, 5)
    names(x) <- paste0(prefix, names(x))
    x
  }
  one <- function(l) paste(l, collapse = " + ")
  sb <- cbind(candidate = one(lb[["candidate"]]), reference = one(lb[["reference"]]), config = lb[["config"]],
              ev[c("id", "section")], cols(ev, ""))
  if (!is.null(al)) sb <- cbind(sb, aligned = one(lb[["aligned"]]), cols(al, "aligned_"))
  sb <- cbind(sb, cols(ss, "msms_"))
  f <- file.path(root, "report", "scoreboard.csv")
  old <- if (file.exists(f)) utils::read.csv(f, stringsAsFactors = FALSE) else NULL
  stale_csv <- !isTRUE(all.equal(old, sb, check.attributes = FALSE))
  stale_readme <- replace_block(file.path(root, "README.md"), "scoreboard",
                                scoreboard_md(ev, link_prefix = EVIDENCE_URL, aligned = al, self = ss, criterion = FALSE),
                                write = !check)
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
