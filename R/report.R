#' Render the scoreboard
#'
#' @param ev Output of [evaluate_claims()].
#' @param claims The register, from [read_claims()].
#' @param link_prefix Prefix for links to each claim's evidence section.
#' @export
scoreboard_md <- function(ev, claims = read_claims(), link_prefix = "articles/evidence.html") {
  lb <- attr(ev, "labels")
  n <- table(factor(ev$status, c("pass", "open", "fail", "reported", "untested")))
  head <- c(sprintf("magenta **%s** against malariasimulation **%s** (%s configuration): %d claims, %d pass, %d open, %d fail, %d reported, %d untested.",
                    sub("^magenta-", "", lb[["candidate"]]), sub("^ms-", "", lb[["reference"]]), lb[["config"]],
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

#' Plot the cells behind a band claim
#'
#' magenta's relative difference from malariasimulation against EIR, on the bank's
#' replicate band (grey bar), faceted by metric and age band. A point outside its
#' band is pink.
#'
#' @param cells Cells of one claim, from `attr(ev, "cells")[[id]]`.
#' @export
plot_cells <- function(cells, grid = utils::read.csv(file.path(mc_root(), "grid.csv"))) {
  cells$EIR <- grid$EIR[match(cells$scenario, grid$scenario)]
  cells$setting <- sub("^eir[0-9.]+_?", "", cells$scenario)
  lab <- paste(cells$metric, if (length(unique(cells$band)) > 1) cells$band,
               if (any(cells$setting != "")) cells$setting)
  cells$facet <- factor(lab, unique(lab[order(match(cells$band, c("all", BANDS)))]))
  ggplot2::ggplot(cells, ggplot2::aes(.data$EIR, 100 * .data$d)) +
    ggplot2::geom_hline(yintercept = 0, colour = "grey50") +
    ggplot2::geom_linerange(ggplot2::aes(ymin = 100 * .data$lower, ymax = 100 * .data$upper),
                            colour = "#2166ac", alpha = 0.25, linewidth = 3) +
    ggplot2::geom_point(ggplot2::aes(colour = .data$ok), size = 1.2) +
    ggplot2::scale_colour_manual(values = c(`TRUE` = "grey20", `FALSE` = "#c51b7d"), guide = "none") +
    ggplot2::scale_x_log10(breaks = sort(unique(cells$EIR)), labels = as.character) +
    ggplot2::facet_wrap(~facet, ncol = min(4, length(unique(cells$facet)))) +
    ggplot2::labs(x = "EIR", y = "magenta vs malariasimulation (%)") +
    ggplot2::theme_bw(base_size = 10)
}

#' Plot whole-population metrics through time in both models
#'
#' The mean over replicates for each 73-day period, for the claims that list
#' `series` in their test.
#'
#' @param labels `attr(ev, "labels")`.
#' @param scenarios,metrics Scenarios and whole-population metrics to draw.
#' @export
plot_series <- function(labels, scenarios, metrics) {
  one <- function(label, model) {
    x <- read_label(label, "timeseries")
    x <- x[x$scenario %in% scenarios & x$metric %in% metrics & (x$model == "magenta" | x$config %in% labels[["config"]]), ]
    x <- stats::aggregate(x["value"], x[c("scenario", "metric", "year")], mean)
    x$model <- model
    x
  }
  x <- rbind(one(labels[["candidate"]], "magenta"), one(labels[["reference"]], "malariasimulation"))
  x$scenario <- factor(x$scenario, intersect(scenarios, x$scenario))
  ggplot2::ggplot(x, ggplot2::aes(.data$year, .data$value, colour = .data$model)) +
    ggplot2::geom_line() +
    ggplot2::scale_colour_manual(values = c(magenta = "#c51b7d", malariasimulation = "#2166ac"), name = NULL) +
    ggplot2::facet_wrap(~ metric + scenario, scales = "free_y", nrow = length(unique(x$metric))) +
    ggplot2::labs(x = "Year", y = NULL) +
    ggplot2::theme_bw(base_size = 10) + ggplot2::theme(legend.position = "bottom")
}
