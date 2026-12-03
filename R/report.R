#' Render the scoreboard
#'
#' @param ev Output of [evaluate_claims()].
#' @param claims The register, from [read_claims()].
#' @param link_prefix Prefix for links to each claim's evidence section.
#' @export
scoreboard_md <- function(ev, claims = read_claims(), link_prefix = "articles/evidence.html") {
  lb <- attr(ev, "labels")
  n <- table(factor(ev$status, c("pass", "open", "fail", "untested")))
  head <- c(sprintf("magenta **%s** against malariasimulation **%s** (%s configuration): %d claims, %d pass, %d open, %d fail, %d untested.",
                    sub("^magenta-", "", lb[["candidate"]]), sub("^ms-", "", lb[["reference"]]), lb[["config"]],
                    nrow(ev), n[["pass"]], n[["open"]], n[["fail"]], n[["untested"]]),
            "", "| | Claim | Criterion | Measured |", "|---|---|---|---|")
  rows <- vapply(seq_len(nrow(ev)), function(i) {
    cl <- claims[[ev$id[i]]]
    sprintf("| %s | [%s](%s#%s) | %s | %s |", verdict_md(ev$status[i]), ev$id[i], link_prefix, ev$id[i],
            md_cell(cl$criterion), md_cell(ev$measured[i]))
  }, "")
  c(head, rows)
}

verdict_md <- function(status) {
  c(pass = "pass", open = "open", fail = "**FAIL**", untested = "untested")[[status]]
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

#' Plot the cells behind a ratio claim
#'
#' Relative difference with its 95% interval against EIR, the tolerance shaded,
#' faceted by metric and band.
#'
#' @param cells Cells of one claim, from `attr(ev, "cells")[[id]]`.
#' @param tol Tolerance of the claim.
#' @export
plot_cells <- function(cells, tol, grid = utils::read.csv(file.path(mc_root(), "grid.csv"))) {
  cells$EIR <- grid$EIR[match(cells$scenario, grid$scenario)]
  cells$facet <- if (length(unique(cells$band)) > 1) {
    factor(paste(cells$metric, cells$band), unique(paste(cells$metric, cells$band)[order(match(cells$band, c("all", BANDS)))]))
  } else cells$metric
  ggplot2::ggplot(cells, ggplot2::aes(.data$EIR, 100 * .data$d)) +
    ggplot2::annotate("rect", xmin = min(cells$EIR) / 1.3, xmax = max(cells$EIR) * 1.3, ymin = -100 * tol, ymax = 100 * tol,
                      fill = "#2166ac", alpha = 0.12) +
    ggplot2::geom_hline(yintercept = 0, colour = "grey50") +
    ggplot2::geom_pointrange(ggplot2::aes(ymin = 100 * (.data$d - SE_K * .data$se),
                                          ymax = 100 * (.data$d + SE_K * .data$se),
                                          colour = agrees(.data$d, .data$se, tol)), size = 0.25) +
    ggplot2::scale_colour_manual(values = c(`TRUE` = "grey20", `FALSE` = "#c51b7d"), guide = "none") +
    ggplot2::scale_x_log10(breaks = sort(unique(cells$EIR)), labels = as.character) +
    ggplot2::facet_wrap(~facet, ncol = min(4, length(unique(cells$facet)))) +
    ggplot2::labs(x = "EIR", y = "magenta vs malariasimulation (%)") +
    ggplot2::theme_bw(base_size = 10)
}
