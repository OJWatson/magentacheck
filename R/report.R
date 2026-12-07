#' Render the scoreboard
#'
#' @param ev Output of [evaluate_claims()].
#' @param claims The register, from [read_claims()].
#' @param link_prefix Prefix for links to each claim's evidence section.
#' @export
scoreboard_md <- function(ev, claims = read_claims(), link_prefix = "articles/evidence.html") {
  lb <- attr(ev, "labels")
  n <- table(factor(ev$status, c("pass", "open", "fail", "reported", "untested")))
  head <- c(sprintf("magenta **%s** against malariasimulation **%s** (%s, %s): %d claims, %d pass, %d open, %d fail, %d reported, %d untested.",
                    sub("^magenta-", "", lb[["candidate"]]), sub("^ms-", "", lb[["reference"]]),
                    lb[["config"]], CONFIGS[[lb[["config"]]]],
                    nrow(ev), n[["pass"]], n[["open"]], n[["fail"]], n[["reported"]], n[["untested"]]),
            "", "| | Claim | Criterion | Measured |", "|---|---|---|---|")
  rows <- vapply(seq_len(nrow(ev)), function(i) {
    cl <- claims[[ev$id[i]]]
    sprintf("| %s | [%s](%s#%s) | %s | %s |", verdict_md(ev$status[i]), ev$id[i], link_prefix, ev$id[i],
            md_cell(cl$criterion), md_cell(ev$measured[i]))
  }, "")
  c(head, rows)
}

verdict_md <- function(status) {
  c(pass = "pass", open = "open", fail = "**FAIL**", reported = "reported", untested = "untested")[[status]]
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
claim_md <- function(ev, claims, id) {
  cl <- claims[[id]]; i <- match(id, ev$id)
  out <- c("", sprintf("### %s {#%s}", id, id), "",
           sprintf("%s. %s", verdict_md(ev$status[i]), cl$claim), "",
           sprintf("*Criterion:* %s.  ", cl$criterion),
           sprintf("*Measured:* %s.", ev$measured[i]))
  if (!is.null(cl$note)) out <- c(out, "", trimws(cl$note))
  c(out, "")
}

#' Plot the cells behind an equivalence claim
#'
#' magenta's relative difference from malariasimulation against EIR with its 90%
#' confidence interval, on the bank's replicate band (blue bar), faceted by metric,
#' age band and setting. The dashed lines are the claim's tolerance. A cell is
#' grey when equivalent, orange when undecided and pink when different.
#'
#' @param cells Cells of one claim, from `attr(ev, "cells")[[id]]`.
#' @param tol The claim's tolerance.
#' @export
plot_cells <- function(cells, tol, grid = utils::read.csv(file.path(mc_root(), "grid.csv"))) {
  cells$EIR <- grid$EIR[match(cells$scenario, grid$scenario)]
  cells$setting <- sub("^eir[0-9.]+_?", "", cells$scenario)
  lab <- paste(cells$metric, if (length(unique(cells$band)) > 1) cells$band,
               if (any(cells$setting != "")) cells$setting)
  cells$facet <- factor(lab, unique(lab[order(match(cells$band, c("all", BANDS)))]))
  ggplot2::ggplot(cells, ggplot2::aes(.data$EIR, 100 * .data$d)) +
    ggplot2::geom_hline(yintercept = 0, colour = "grey50") +
    ggplot2::geom_hline(yintercept = c(-100, 100) * tol, colour = "grey40", linetype = "dashed") +
    ggplot2::geom_linerange(ggplot2::aes(ymin = 100 * .data$lower, ymax = 100 * .data$upper),
                            colour = "#2166ac", alpha = 0.2, linewidth = 3) +
    ggplot2::geom_pointrange(ggplot2::aes(ymin = 100 * .data$ci_lo, ymax = 100 * .data$ci_hi, colour = .data$verdict),
                             size = 0.2) +
    ggplot2::scale_colour_manual(values = c(equivalent = "grey20", undecided = "#e08214", different = "#c51b7d"),
                                 name = NULL) +
    ggplot2::scale_x_log10(breaks = sort(unique(cells$EIR)), labels = as.character) +
    ggplot2::facet_wrap(~facet, ncol = min(4, length(unique(cells$facet)))) +
    ggplot2::labs(x = "EIR", y = "magenta vs malariasimulation (%)") +
    ggplot2::theme_bw(base_size = 10) + ggplot2::theme(legend.position = "bottom")
}

#' Plot realised against requested EIR
#'
#' Each model's realised EIR as a percentage above or below the requested EIR, with
#' its 90% confidence interval, faceted by setting. The dashed lines are the claim's
#' tolerance; open points are scenarios not shown to be on target.
#'
#' @param cells Cells of an EIR target claim.
#' @param tol The claim's tolerance.
#' @export
plot_target <- function(cells, tol, grid = utils::read.csv(file.path(mc_root(), "grid.csv"))) {
  cells$EIR <- grid$EIR[match(cells$scenario, grid$scenario)]
  lab <- c("ft 0.4", ft0 = "ft 0", ft80 = "ft 0.8", n1e4 = "10,000 people")
  setting <- sub("^eir[0-9.]+_?", "", cells$scenario)
  setting <- ifelse(setting == "", lab[[1]], ifelse(setting %in% names(lab), lab[setting], setting))
  cells$setting <- factor(setting, unique(setting))
  cells$who <- ifelse(cells$model == "magenta", "magenta", paste("malariasimulation,", CONFIGS[[REFERENCE[["config"]]]]))
  cells$on <- cells$verdict == "equivalent"
  ggplot2::ggplot(cells, ggplot2::aes(.data$EIR, 100 * .data$d, colour = .data$who, group = .data$who)) +
    ggplot2::geom_hline(yintercept = 0, colour = "grey50") +
    ggplot2::geom_hline(yintercept = c(-100, 100) * tol, colour = "grey40", linetype = "dashed") +
    ggplot2::geom_linerange(ggplot2::aes(ymin = 100 * .data$ci_lo, ymax = 100 * .data$ci_hi),
                            position = ggplot2::position_dodge(width = 0.15)) +
    ggplot2::geom_point(ggplot2::aes(shape = .data$on), fill = "white", size = 2,
                        position = ggplot2::position_dodge(width = 0.15)) +
    ggplot2::scale_shape_manual(values = c("TRUE" = 16, "FALSE" = 21), labels = c("TRUE" = "on target", "FALSE" = "not shown on target"), name = NULL) +
    ggplot2::scale_colour_manual(values = MODEL_COLOURS, name = NULL) +
    ggplot2::scale_x_log10(breaks = sort(unique(cells$EIR)), labels = as.character) +
    ggplot2::facet_wrap(~setting, ncol = 3) +
    ggplot2::labs(x = "requested EIR", y = "realised vs requested EIR (%)") +
    ggplot2::theme_bw(base_size = 10) + ggplot2::theme(legend.position = "bottom", legend.box = "vertical")
}

#' Plot the values behind a claim in both models
#'
#' The value of each metric against EIR in magenta and in each malariasimulation
#' configuration: one point per replicate and a line through the means, so the size
#' of a relative difference can be read against the level and the trend.
#'
#' @param labels `attr(ev, "labels")`.
#' @param test The claim's `test`.
#' @param configs malariasimulation configurations to draw.
#' @export
plot_values <- function(labels, test, grid = utils::read.csv(file.path(mc_root(), "grid.csv")),
                        configs = labels[["config"]]) {
  sc <- claim_scenarios(test, grid)
  pick <- function(x) x[x$scenario %in% sc & x$metric %in% test$metric &
                        (if (is.null(test$band)) x$band == "all" else x$band %in% test$band), ]
  cand <- pick(read_label(labels[["candidate"]]))
  cand <- cand[magenta_config(cand) == (labels["candidate_config"] %|na|% "default"), ]
  ref <- pick(read_label(labels[["reference"]]))
  ref <- ref[ref$config %in% configs, ]
  x <- rbind(cbind(cand, who = "magenta"),
             cbind(ref, who = paste("malariasimulation,", CONFIGS[ref$config])))
  if (!nrow(x)) return(NULL)
  x$EIR <- grid$EIR[match(x$scenario, grid$scenario)]
  x$setting <- sub("^eir[0-9.]+_?", "", x$scenario)
  lab <- paste(x$metric, if (!is.null(test$band)) x$band, if (any(x$setting != "")) x$setting)
  x$facet <- factor(lab, unique(lab[order(match(x$band, c("all", BANDS)), match(x$metric, test$metric))]))
  m <- stats::aggregate(x["value"], x[c("who", "facet", "EIR")], mean)
  cols <- MODEL_COLOURS
  ggplot2::ggplot(x, ggplot2::aes(.data$EIR, .data$value, colour = .data$who)) +
    ggplot2::geom_point(size = 0.6, alpha = 0.4) +
    ggplot2::geom_line(data = m) +
    ggplot2::scale_colour_manual(values = cols, name = NULL) +
    ggplot2::scale_x_log10(breaks = sort(unique(x$EIR)), labels = as.character) +
    ggplot2::facet_wrap(~facet, scales = "free_y", ncol = min(4, length(unique(x$facet)))) +
    ggplot2::labs(x = "EIR", y = NULL) +
    ggplot2::theme_bw(base_size = 10) + ggplot2::theme(legend.position = "bottom")
}

#' Plot whole-population metrics through time in both models
#'
#' The mean over replicates for each 73-day period, for the claims that list
#' `series` in their test.
#'
#' @param labels `attr(ev, "labels")`.
#' @param scenarios,metrics Scenarios and whole-population metrics to draw.
#' @param configs malariasimulation configurations to draw.
#' @export
plot_series <- function(labels, scenarios, metrics, configs = labels[["config"]]) {
  one <- function(label) {
    x <- read_label(label, "timeseries")
    x <- x[x$scenario %in% scenarios & x$metric %in% metrics &
           (if (x$model[1] == "magenta") magenta_config(x) == (labels["candidate_config"] %|na|% "default")
            else x$config %in% configs), ]
    if (!nrow(x)) return(NULL)
    x <- stats::aggregate(x["value"], x[c("model", "config", "scenario", "metric", "year")], mean)
    x$who <- ifelse(x$model == "magenta", "magenta", paste("malariasimulation,", CONFIGS[x$config]))
    x
  }
  x <- rbind(one(labels[["candidate"]]), one(labels[["reference"]]))
  x$scenario <- factor(x$scenario, intersect(scenarios, x$scenario))
  cols <- MODEL_COLOURS
  ggplot2::ggplot(x, ggplot2::aes(.data$year, .data$value, colour = .data$who)) +
    ggplot2::geom_line() +
    ggplot2::scale_colour_manual(values = cols, name = NULL) +
    ggplot2::facet_wrap(~ metric + scenario, scales = "free_y", nrow = length(unique(x$metric))) +
    ggplot2::labs(x = "Year", y = NULL) +
    ggplot2::theme_bw(base_size = 10) + ggplot2::theme(legend.position = "bottom")
}

#' Write the scoreboard
#'
#' Evaluates the register for one magenta label against the bank and writes
#' `report/scoreboard.csv` and the scoreboard block in `README.md`.
#'
#' @param candidate magenta label under `data/`; the most recent by default.
#' @param check If TRUE, writes nothing and stops if either file is stale.
#' @return The evaluated claims, invisibly.
#' @export
write_scoreboard <- function(candidate = latest_label("magenta"), check = FALSE, root = mc_root()) {
  ev <- evaluate_claims(candidate = candidate)
  lb <- attr(ev, "labels")
  sb <- cbind(candidate = lb[["candidate"]], reference = lb[["reference"]], config = lb[["config"]],
              ev[c("id", "section", "status", "measured")])
  f <- file.path(root, "report", "scoreboard.csv")
  old <- if (file.exists(f)) utils::read.csv(f, stringsAsFactors = FALSE) else NULL
  stale_csv <- !isTRUE(all.equal(old, sb, check.attributes = FALSE))
  stale_readme <- replace_block(file.path(root, "README.md"), "scoreboard",
                                scoreboard_md(ev, link_prefix = EVIDENCE_URL), write = !check)
  if (!check && stale_csv) utils::write.csv(sb, f, row.names = FALSE)
  for (i in seq_len(nrow(ev))) cat(sprintf("%-9s %-20s %s\n", toupper(ev$status[i]), ev$id[i], ev$measured[i]))
  if (check && (stale_csv || stale_readme)) {
    stop("stale: ", paste(c("report/scoreboard.csv", "README.md")[c(stale_csv, stale_readme)], collapse = ", "))
  }
  invisible(ev)
}

EVIDENCE_URL <- "https://ojwatson.github.io/magentacheck/articles/evidence.html"
