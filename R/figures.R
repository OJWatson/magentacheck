#' Figure for one claim
#'
#' One figure per claim, in one style. For an equivalence or drift claim: the values
#' of the four runs across the grid, and magenta's and magenta aligned's difference
#' from malariasimulation in every cell with its 90% CI against the cell's tolerance.
#' A claim with `series` shows the series through time in place of the values. The
#' EIR target, replicate spread and speed claims have their own two panels.
#'
#' @param id Claim id.
#' @param claims The register, from [read_claims()].
#' @param ev,aligned Output of [evaluate_claims()] for magenta and for magenta
#'   aligned (or NULL).
#' @param labels Output of [site_labels()].
#' @return A list with `plot` (a patchwork) and its `height` in inches at 11 inches
#'   wide, or NULL when the claim has nothing to draw.
#' @export
plot_claim <- function(id, claims, ev, aligned = NULL, labels = site_labels(),
                       grid = utils::read.csv(file.path(mc_root(), "grid.csv"))) {
  cl <- claims[[id]]
  cells <- attr(ev, "cells")[[id]]
  if (is.null(cells) || !NROW(cells) || cl$test$type %in% c("report", "pending")) return(NULL)
  ca <- if (!is.null(aligned)) attr(aligned, "cells")[[id]]
  f <- switch(cl$test$type, target = fig_target, spread = fig_spread, runtime = fig_runtime, fig_cells)
  out <- f(cl$test, cells, ca, labels, grid)
  cap <- paste(strwrap(paste(out$caption, collapse = " "), 165), collapse = "\n")
  out$plot <- out$plot +
    patchwork::plot_annotation(title = sub("\\.$", "", trimws(cl$claim)), caption = cap, theme = theme_mc())
  out
}

#' @rdname plot_claim
#' @param path File to write the figure to (PNG, 2200 pixels wide).
#' @return `save_claim_figure()`: `path`, or NULL when there is no figure.
#' @export
save_claim_figure <- function(path, id, claims, ev, aligned = NULL, labels = site_labels()) {
  f <- plot_claim(id, claims, ev, aligned, labels)
  if (is.null(f)) return(NULL)
  dir.create(dirname(path), showWarnings = FALSE, recursive = TRUE)
  ggplot2::ggsave(path, f$plot, width = 11, height = f$height, dpi = 200, bg = "white")
  path
}

# ---- one figure per kind of claim -----------------------------------------------

# equivalence and drift claims: values (or series) above or beside the difference
fig_cells <- function(t, cells, aligned, labels, grid) {
  d <- dep_data(cells, aligned, grid)
  red <- t$type == "reduction"
  tol <- sprintf(if (red) "±%g points" else "±%g%%", 100 * t$tol)
  what <- if (t$type == "drift") {
    "Difference: the change in magenta's and magenta aligned's difference from malariasimulation between years 4–7 and 7–10, in %, with its 90% CI."
  } else if (red) {
    sprintf(paste("Difference: magenta's and magenta aligned's reduction, 1 − mean over years %g–%g / mean over years %g–%g,",
                  "minus malariasimulation's, in percentage points, with its 90%% CI (Welch t)."),
            t$post[[1]], t$post[[2]], t$pre[[1]], t$pre[[2]])
  } else {
    "Difference: magenta's and magenta aligned's mean against malariasimulation's, in %, with its 90% CI (Welch t)."
  }
  dep_cap <- c(what, sprintf(paste("The grey bar is each cell's tolerance, %s widened to malariasimulation's",
                                   "replicate SD where that is larger. Filled: equivalent; open: undecided; cross: different."), tol))
  multi <- length(unique(d$metric)) > 1
  if (length(t$band) > 2) {
    # age profiles: values at a few EIRs, every cell in a row of EIRs below
    show <- if (multi) 8 else c(1, 8, 64)
    v <- values_data(labels, t, unique(d$scenario), grid)
    v <- v[v$EIR %in% show, ]
    v$x <- match(v$band, BANDS); d$x <- match(d$band, BANDS)
    v$facet <- if (multi) metric_factor(v$metric, t$metric) else eir_factor(v$EIR)
    d$EIRf <- eir_factor(d$EIR)
    d$mrow <- metric_factor(d$metric, t$metric)
    top <- values_panel(run_summary(v, c("facet", "x")), band_axis(), "age band") +
      ggplot2::facet_wrap(~facet, nrow = 1, scales = "free_y")
    bottom <- dep_panel(d, band_axis(angle = 90), 0.45, 0.3) +
      if (multi) ggplot2::facet_grid(mrow ~ EIRf) else ggplot2::facet_wrap(~EIRf, nrow = 1)
    nr <- if (multi) length(unique(d$metric)) else 1
    shown <- sprintf("Values at EIR %s of the %d EIRs; the difference panel has every cell.",
                     paste(show, collapse = ", "), length(unique(d$EIR)))
    if (!is.null(t$min_ref)) shown <- paste(shown, sprintf("Cells where malariasimulation's value is under %g are not scored.", t$min_ref))
    return(list(plot = patchwork::wrap_plots(top, bottom, ncol = 1, heights = c(2.4, 2.2 * nr)),
                height = 2.1 + 2.6 + 2.2 * nr * (if (multi) 0.62 else 1),
                caption = c(VALUES_CAP, shown, dep_cap)))
  }
  d$x <- d$EIR
  d$facet <- cell_facet(d, t$metric)
  ylab <- if (red) "reduction minus malariasimulation's (points)" else "difference from malariasimulation (%)"
  bottom <- dep_panel(d, eir_axis(d$EIR), 0.12, 10^0.07, log_x = TRUE, ylab = ylab)
  # many metrics and settings: a row per metric, a column per setting
  nr <- 1
  if (length(unique(d$facet)) > 6) {
    nr <- length(unique(d$metric))
    d$mrow <- metric_factor(d$metric, t$metric)
    d$scol <- factor(SETTING_LABELS[d$setting], unique(SETTING_LABELS[d$setting[order(match(d$scenario, grid$scenario))]]))
    bottom <- dep_panel(d, eir_axis(d$EIR), 0.12, 10^0.07, log_x = TRUE, ylab = ylab) +
      ggplot2::facet_grid(mrow ~ scol, scales = "free_y")
  } else {
    bottom <- bottom + ggplot2::facet_wrap(~facet, nrow = 1)
  }
  if (!is.null(t$series)) {
    from <- min(WINDOW[1], t$pre[[1]])
    top <- series_panel(labels, unique(d$scenario), t$series, grid, from)
    cap <- if (red) {
      c(sprintf("Top: each 73-day period from year %g: the mean of magenta's and magenta aligned's 10 replicates,", from),
        "malariasimulation's median (dashed) with its replicate band shaded. Nets and spraying start at the dotted line.",
        "fleet is left out: it was run with the earlier set-up of nets and spraying.")
    } else SERIES_CAP
    return(list(plot = patchwork::wrap_plots(top, bottom, ncol = 1, heights = c(1.9 * length(t$series), 2.4 * nr^0.8)),
                height = 2.2 + 1.9 * length(t$series) + 2.4 * nr^0.8,
                caption = c(cap, dep_cap)))
  }
  v <- values_data(labels, t, unique(d$scenario), grid)
  v$x <- v$EIR
  v$facet <- cell_facet(v, t$metric)
  top <- values_panel(run_summary(v, c("facet", "x")), eir_axis(v$EIR)) +
    ggplot2::facet_wrap(~facet, nrow = 1, scales = "free_y")
  if (length(unique(d$facet)) == 1) {
    return(list(plot = patchwork::wrap_plots(top, bottom, nrow = 1), height = 5.4, caption = c(VALUES_CAP, dep_cap)))
  }
  list(plot = patchwork::wrap_plots(top, bottom, ncol = 1), height = 7.2, caption = c(VALUES_CAP, dep_cap))
}

# realised against requested EIR in every scenario, malariasimulation included
fig_target <- function(t, cells, aligned, labels, grid) {
  keep <- c("scenario", "d", "ci_lo", "ci_hi", "tol_cell", "verdict")
  d <- rbind(cbind(cells[cells$model == "magenta", keep], who = "magenta"),
             if (!is.null(aligned)) cbind(aligned[aligned$model == "magenta", keep], who = "magenta aligned"),
             cbind(cells[cells$model == "malariasimulation", keep], who = "malariasimulation"))
  sc <- grid$scenario[grid$scenario %in% d$scenario]
  fl <- model_rows(labels)
  fl <- fl[fl$who == "fleet" & fl$metric == "realised_eir" & fl$band == "all" & fl$scenario %in% sc, ]
  fl$d <- fl$value / grid$EIR[match(fl$scenario, grid$scenario)] - 1
  fl$x <- match(fl$scenario, sc); d$x <- match(d$scenario, sc)
  d$facet <- fl$facet <- "realised EIR against the request"
  short <- c(ft0 = "ft 0", ft80 = "ft 0.8", n1e4 = "N 10k")
  set <- short[sub("^eir[0-9.]+_?", "", sc)]
  lab <- paste0(grid$EIR[match(sc, grid$scenario)], ifelse(is.na(set), "", paste0("\n", set)))
  p <- dep_panel(d, ggplot2::scale_x_continuous(breaks = seq_along(sc), labels = lab), 0.6, 0.4,
                 colour_guide = TRUE) +
    ggplot2::geom_point(data = fl, ggplot2::aes(.data$x, 100 * .data$d), shape = 23, fill = "white",
                        colour = MODEL_COLOURS[["fleet"]], size = 2.2, inherit.aes = FALSE) +
    ggplot2::facet_wrap(~facet) +
    ggplot2::labs(x = "requested EIR (ft: treatment coverage; N 10k: 10,000 people)", y = "realised against requested EIR (%)") +
    ggplot2::theme(axis.text.x = ggplot2::element_text(size = ggplot2::rel(0.75), lineheight = 0.9))
  list(plot = patchwork::wrap_plots(p), height = 5.6,
       caption = c("Each run's realised EIR against the EIR it was given, in %, with its 90% CI over 10 replicates;",
                   "fleet (hollow diamond) is one deterministic run.",
                   sprintf("The grey bar is each scenario's tolerance, ±%g%% widened to malariasimulation's replicate SD where that is larger.", 100 * t$tol),
                   "Filled: on target; open: not shown to be on target; cross: off target. The verdict is magenta's."))
}

# between-replicate spread: each run's CV, and magenta's SD over malariasimulation's
fig_spread <- function(t, cells, aligned, labels, grid) {
  x <- model_rows(labels)
  x <- x[x$who != "fleet" & x$scenario %in% cells$scenario & x$metric %in% t$metric & x$band == "all", ]
  s <- stats::aggregate(x["value"], x[c("who", "scenario", "metric")], function(v) 100 * stats::sd(v) / mean(v))
  s$x <- grid$EIR[match(s$scenario, grid$scenario)]
  s$facet <- metric_factor(s$metric, t$metric)
  s$who <- factor(s$who, rev(names(MODEL_COLOURS)))
  top <- ggplot2::ggplot(s, ggplot2::aes(.data$x, .data$value, colour = .data$who)) +
    ggplot2::geom_line(linewidth = 0.6) + ggplot2::geom_point(size = 1.4) +
    model_scales(s$who) + eir_axis(s$x) + ggplot2::scale_y_log10() +
    ggplot2::facet_wrap(~facet, nrow = 1, scales = "free_y") +
    ggplot2::labs(x = NULL, y = "replicate SD / mean (%)") + theme_mc()
  d <- rbind(cbind(cells, who = "magenta"), if (!is.null(aligned)) cbind(aligned, who = "magenta aligned"))
  d$x <- grid$EIR[match(d$scenario, grid$scenario)]
  d$facet <- metric_factor(d$metric, t$metric)
  d$verdict <- ifelse(d$inside, "inside", "outside")
  b <- unique(d[c("facet", "x", "lo", "hi")])
  w <- 10^0.07
  bottom <- ggplot2::ggplot(d, ggplot2::aes(.data$x, .data$ratio, colour = .data$who)) +
    ggplot2::geom_rect(data = b, ggplot2::aes(xmin = .data$x / w, xmax = .data$x * w, ymin = .data$lo, ymax = .data$hi,
                                              fill = "95% interval of one cell's ratio"), inherit.aes = FALSE) +
    ggplot2::geom_hline(yintercept = 1, colour = AXIS_COL) +
    ggplot2::geom_hline(yintercept = unlist(t$bounds), colour = INK2, linetype = "22", linewidth = 0.4) +
    ggplot2::geom_point(ggplot2::aes(shape = .data$verdict), size = 1.8, position = ggplot2::position_dodge(0.12)) +
    ggplot2::scale_shape_manual(values = c(inside = 16, outside = 4), labels = c(inside = "inside it", outside = "outside it")) +
    ggplot2::scale_fill_manual(values = c("95% interval of one cell's ratio" = TOL_FILL)) +
    ggplot2::scale_colour_manual(values = MODEL_COLOURS, guide = "none") +
    ggplot2::scale_y_log10() + eir_axis(d$x) + ggplot2::facet_wrap(~facet, nrow = 1) +
    ggplot2::labs(x = "EIR (log scale)", y = "SD ratio to malariasimulation") + theme_mc()
  list(plot = patchwork::wrap_plots(top, bottom, ncol = 1), height = 7.2,
       caption = c("Top: each run's SD over its 10 replicates as a share of its mean (fleet is deterministic, so has no spread).",
                   "Bottom: magenta's and magenta aligned's replicate SD over malariasimulation's in each cell; the grey bar is",
                   "the 95% interval of that ratio if the two spreads were the same (F distribution), and the dashed lines are the",
                   sprintf("claim's bounds, %g to %g, which the pooled ratio's 90%% interval must sit inside.", t$bounds[[1]], t$bounds[[2]])))
}

# minutes per run, and magenta over malariasimulation
fig_runtime <- function(t, cells, aligned, labels, grid) {
  eir <- function(x) grid$EIR[match(x$scenario, grid$scenario)]
  m <- rbind(data.frame(x = eir(cells), value = cells$elapsed_min_cand, ratio = cells$ratio, who = "magenta"),
             if (!is.null(aligned)) data.frame(x = eir(aligned), value = aligned$elapsed_min_cand, ratio = aligned$ratio,
                                               who = "magenta aligned"),
             data.frame(x = eir(cells), value = cells$elapsed_min_ref, ratio = NA, who = "malariasimulation"))
  m$facet <- "minutes per run"
  left <- ggplot2::ggplot(m, ggplot2::aes(.data$x, .data$value, colour = .data$who)) +
    ggplot2::geom_line(linewidth = 0.6) + ggplot2::geom_point(size = 1.6) +
    model_scales(m$who) + eir_axis(m$x) + ggplot2::scale_y_log10() + ggplot2::facet_wrap(~facet) +
    ggplot2::labs(x = "EIR (log scale)", y = NULL) + theme_mc()
  r <- m[!is.na(m$ratio), ]
  r$facet <- "time over malariasimulation's"
  r$verdict <- ifelse(r$ratio <= t$max_ratio, "within", "over")
  right <- ggplot2::ggplot(r, ggplot2::aes(.data$x, .data$ratio, colour = .data$who)) +
    ggplot2::geom_hline(yintercept = t$max_ratio, colour = INK2, linetype = "22", linewidth = 0.4) +
    ggplot2::geom_line(linewidth = 0.6) + ggplot2::geom_point(ggplot2::aes(shape = .data$verdict), size = 1.8) +
    ggplot2::scale_shape_manual(values = c(within = 16, over = 4), labels = c(within = "within the limit", over = "over it")) +
    ggplot2::scale_colour_manual(values = MODEL_COLOURS, guide = "none") +
    eir_axis(r$x) + ggplot2::expand_limits(y = 0) + ggplot2::facet_wrap(~facet) +
    ggplot2::labs(x = "EIR (log scale)", y = NULL) + theme_mc()
  list(plot = patchwork::wrap_plots(left, right, nrow = 1), height = 5,
       caption = c("Mean minutes per run of 100,000 people for 10 years on one cluster core; malariasimulation with individual",
                   sprintf("mosquitoes. The dashed line is the claim's limit, %g× malariasimulation's time.", t$max_ratio),
                   "fleet is not timed here."))
}

# ---- panels ---------------------------------------------------------------------

values_data <- function(labels, t, scenarios, grid) {
  x <- model_rows(labels)
  x <- x[x$scenario %in% scenarios & x$metric %in% t$metric &
         (if (is.null(t$band)) x$band == "all" else x$band %in% t$band), ]
  x$EIR <- grid$EIR[match(x$scenario, grid$scenario)]
  x$setting <- sub("^eir[0-9.]+_?", "", x$scenario)
  x
}

# malariasimulation's median and replicate band, the other runs' means
run_summary <- function(x, by) {
  ms <- x[x$who == "malariasimulation", ]
  b <- stats::aggregate(ms["value"], ms[by], function(v) unlist(replicate_band(v)))
  ot <- x[x$who != "malariasimulation", ]
  m <- stats::aggregate(ot["value"], ot[c(by, "who")], mean)
  rbind(data.frame(b[by], who = "malariasimulation", mid = b$value[, "centre"], lo = b$value[, "lower"],
                   hi = b$value[, "upper"]),
        data.frame(m[by], who = m$who, mid = m$value, lo = NA, hi = NA))
}

values_panel <- function(s, xscale, xlab = "EIR (log scale)", points = TRUE) {
  s$who <- factor(s$who, rev(names(MODEL_COLOURS)))
  s <- s[order(s$who), ]
  ggplot2::ggplot(s, ggplot2::aes(.data$x, .data$mid, colour = .data$who)) +
    ggplot2::geom_ribbon(data = s[s$who == "malariasimulation", ],
                         ggplot2::aes(.data$x, ymin = .data$lo, ymax = .data$hi, fill = .data$who),
                         inherit.aes = FALSE, alpha = 0.22) +
    ggplot2::geom_line(ggplot2::aes(linetype = .data$who), linewidth = 0.6) +
    (if (points) ggplot2::geom_point(ggplot2::aes(shape = .data$who), size = 1.5, fill = "white")) +
    theme_mc() + model_scales(s$who) + xscale +
    ggplot2::labs(x = xlab, y = NULL)
}

# the four runs: colour, line and point together, so the panel reads in greyscale
model_scales <- function(who = names(MODEL_COLOURS)) {
  lv <- intersect(names(MODEL_COLOURS), who)
  list(ggplot2::scale_colour_manual(values = MODEL_COLOURS, breaks = lv, limits = lv),
       ggplot2::scale_linetype_manual(values = c(magenta = "solid", "magenta aligned" = "solid",
                                                 malariasimulation = "22", fleet = "11"), breaks = lv, limits = lv),
       ggplot2::scale_shape_manual(values = c(magenta = 16, "magenta aligned" = 24, malariasimulation = NA, fleet = NA),
                                   breaks = lv, limits = lv),
       # malariasimulation's key carries its replicate band
       ggplot2::scale_fill_manual(values = c(magenta = NA, "magenta aligned" = NA,
                                             malariasimulation = MODEL_COLOURS[["malariasimulation"]], fleet = NA),
                                  breaks = lv, limits = lv, na.value = NA),
       ggplot2::guides(colour = ggplot2::guide_legend(order = 1, override.aes = list(linewidth = 0.8)),
                       linetype = ggplot2::guide_legend(order = 1), shape = ggplot2::guide_legend(order = 1),
                       fill = ggplot2::guide_legend(order = 1)))
}

dep_data <- function(cells, aligned, grid) {
  keep <- c("scenario", "metric", "band", "d", "ci_lo", "ci_hi", "tol_cell", "verdict")
  d <- rbind(cbind(cells[keep], who = "magenta"), if (!is.null(aligned)) cbind(aligned[keep], who = "magenta aligned"))
  d$EIR <- grid$EIR[match(d$scenario, grid$scenario)]
  d$setting <- sub("^eir[0-9.]+_?", "", d$scenario)
  d
}

# difference from malariasimulation in each cell: its tolerance as a grey bar, the
# difference with its CI, filled, open or a cross by the cell's verdict
dep_panel <- function(d, xscale, dodge, half, log_x = FALSE, colour_guide = FALSE, xlab = "age band",
                      ylab = "difference from malariasimulation (%)") {
  tl <- unique(d[intersect(c("facet", "EIRf", "mrow", "x", "tol_cell"), names(d))])
  tl <- stats::aggregate(tl["tol_cell"], tl[setdiff(names(tl), "tol_cell")], max)
  tl$lo <- if (log_x) tl$x / half else tl$x - half
  tl$hi <- if (log_x) tl$x * half else tl$x + half
  pos <- ggplot2::position_dodge(width = dodge)
  ggplot2::ggplot(d, ggplot2::aes(.data$x, 100 * .data$d, colour = .data$who, group = .data$who)) +
    ggplot2::geom_rect(data = tl, ggplot2::aes(xmin = .data$lo, xmax = .data$hi, ymin = -100 * .data$tol_cell,
                                               ymax = 100 * .data$tol_cell, fill = "cell tolerance"), inherit.aes = FALSE) +
    ggplot2::geom_hline(yintercept = 0, colour = AXIS_COL) +
    ggplot2::geom_linerange(ggplot2::aes(ymin = 100 * .data$ci_lo, ymax = 100 * .data$ci_hi), position = pos,
                            linewidth = 0.45) +
    ggplot2::geom_point(ggplot2::aes(shape = .data$verdict), fill = "white", size = 1.6, stroke = 0.7, position = pos) +
    ggplot2::scale_shape_manual(values = c(equivalent = 16, undecided = 21, different = 4),
                                limits = c("equivalent", "undecided", "different")) +
    ggplot2::scale_fill_manual(values = c("cell tolerance" = TOL_FILL)) +
    ggplot2::scale_colour_manual(values = MODEL_COLOURS, guide = if (colour_guide) "legend" else "none") +
    ggplot2::scale_y_continuous(labels = function(b) gsub("-", "−", format(b, trim = TRUE))) +
    theme_mc() + xscale +
    ggplot2::labs(x = if (log_x) "EIR (log scale)" else xlab, y = ylab) +
    ggplot2::guides(shape = ggplot2::guide_legend(order = 2), fill = ggplot2::guide_legend(order = 1))
}

series_panel <- function(labels, scenarios, metrics, grid, from = WINDOW[1]) {
  x <- model_rows(labels, "timeseries")
  x <- x[x$scenario %in% scenarios & x$metric %in% metrics & x$year > from, ]
  x$x <- x$year
  sc <- grid$scenario[grid$scenario %in% scenarios]
  lab <- vapply(sc, function(s) sub(", ", "\n", cell_label(data.frame(scenario = s, band = "all"), grid = grid)), "")
  x$col <- factor(lab[match(x$scenario, sc)], lab)
  x$row <- metric_factor(x$metric, metrics)
  s <- run_summary(x, c("row", "col", "x"))
  at <- unique(grid$int_year[grid$scenario %in% scenarios])
  values_panel(s, ggplot2::scale_x_continuous(breaks = seq(from, WINDOW[2], 2)), "year", points = FALSE) +
    (if (from < WINDOW[1] && length(at) == 1 && !is.na(at)) {
      ggplot2::geom_vline(xintercept = at, colour = AXIS_COL, linetype = "11", linewidth = 0.4)
    }) +
    ggplot2::facet_wrap(~ row + col, nrow = length(metrics), scales = "free_y",
                        # many columns: the metric on a line of its own, so the strips fit
                        labeller = function(l) {
                          if (length(sc) > 4) list(paste(l[[1]], l[[2]], sep = "\n"))
                          else ggplot2::label_value(l, multi_line = FALSE)
                        })
}

cell_facet <- function(x, metrics) {
  parts <- cbind(metric_label(x$metric), ifelse(x$band %in% BANDS, paste("age", x$band), ""),
                 ifelse(x$setting %in% names(SETTING_LABELS), SETTING_LABELS[x$setting], ""))
  lab <- apply(parts, 1, function(p) paste(p[nzchar(p)], collapse = ", "))
  factor(lab, unique(lab[order(match(x$metric, metrics), match(x$band, c("all", BANDS)), x$setting)]))
}

metric_factor <- function(m, metrics) factor(metric_label(m), unique(metric_label(metrics)))
eir_factor <- function(e) factor(sprintf("EIR %g", e), sprintf("EIR %g", sort(unique(e))))
eir_axis <- function(e) ggplot2::scale_x_log10(breaks = sort(unique(e)), labels = function(b) format(b, trim = TRUE, drop0trailing = TRUE))
band_axis <- function(angle = 45) {
  list(ggplot2::scale_x_continuous(breaks = seq_along(BANDS), labels = BANDS),
       ggplot2::theme(axis.text.x = ggplot2::element_text(angle = angle, hjust = 1, vjust = if (angle == 90) 0.5 else 1)))
}

theme_mc <- function(base_size = 12) {
  font <- if (requireNamespace("systemfonts", quietly = TRUE) &&
              "Lato" %in% systemfonts::system_fonts()$family) "Lato" else ""
  el <- ggplot2::element_text
  ggplot2::theme_minimal(base_size = base_size, base_family = font) +
    ggplot2::theme(
      text = el(colour = INK),
      plot.title = el(face = "bold", size = ggplot2::rel(1.25), hjust = 0, margin = ggplot2::margin(b = 8)),
      plot.caption = el(colour = MUTED, size = ggplot2::rel(0.8), hjust = 0, lineheight = 1.2,
                        margin = ggplot2::margin(t = 10)),
      plot.title.position = "plot", plot.caption.position = "plot",
      panel.grid.major = ggplot2::element_line(colour = "#E5E7EB", linewidth = 0.35),
      panel.grid.minor = ggplot2::element_blank(),
      axis.ticks = ggplot2::element_blank(),
      axis.title = el(colour = INK2, size = ggplot2::rel(0.85)),
      axis.text = el(colour = INK2, size = ggplot2::rel(0.75)),
      legend.position = "top", legend.justification = "left",
      legend.title = ggplot2::element_blank(), legend.text = el(size = ggplot2::rel(0.85)),
      legend.margin = ggplot2::margin(0, 0, 0, 0), legend.box.spacing = ggplot2::unit(4, "pt"),
      legend.key.width = ggplot2::unit(1.4, "lines"),
      strip.text = el(face = "bold", colour = INK, hjust = 0, size = ggplot2::rel(0.8)),
      panel.spacing = ggplot2::unit(0.9, "lines"),
      plot.background = ggplot2::element_rect(fill = "white", colour = NA),
      plot.margin = ggplot2::margin(8, 12, 6, 8))
}

INK <- "#111827"
INK2 <- "#4B5563"
MUTED <- "#7C818A"
AXIS_COL <- "#9CA3AF"
TOL_FILL <- "#E3E6EA"

VALUES_CAP <- c("Values: the mean of magenta's and magenta aligned's 10 replicates; malariasimulation's median (dashed)",
                "with its replicate band, median ± 1.28 SD, shaded (narrow at 100,000 people); fleet (dotted) is one deterministic run.")
SERIES_CAP <- c("Top: each 73-day period of the comparison window, years 4–10: the mean of magenta's and magenta aligned's",
                "10 replicates, malariasimulation's median (dashed) with its replicate band shaded, and fleet (dotted).")
