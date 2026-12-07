#' What each difference between the models does
#'
#' Each row of `EFFECTS` compares two runs that differ in one thing, or in everything
#' (magenta against malariasimulation as each is run) or nothing (magenta made to do
#' what malariasimulation does). The first run of each pair has the choice named, the
#' second does without it, so `d = first / second - 1` is how much that choice moves
#' an output. Runs are `model/config`: magenta's configurations are in `params.yml`
#' (`default` is magenta as it is), malariasimulation's are the bank's, and fleet's are
#' its two infection draws (deterministic, so no interval). All are over the
#' transmission group of the grid.
#'
#' @rdname effects
#' @export
EFFECTS <- data.frame(
  effect = c("magenta against malariasimulation", "magenta doing what malariasimulation does",
             "Infections per bite", "Infections per bite in fleet", "Biting heterogeneity",
             "Individual mosquitoes", "Prophylaxis and age limit"),
  detail = c("each as run here: magenta as it is, malariasimulation in its parity configuration",
             "magenta with five biting groups and one infection draw per bitten person-day, against malariasimulation",
             "magenta drawing for every infectious bite, against one draw per bitten person-day",
             "fleet drawing for every infectious bite, against one draw per bitten person-day",
             "magenta's lognormal biting rates, against malariasimulation's five fixed groups, in magenta",
             "malariasimulation with individual mosquitoes, against its mosquito ODE",
             "malariasimulation's own AL prophylaxis and no age limit, against magenta's (its parity configuration)"),
  first = c("magenta/default", "magenta/matched", "magenta/default", "fleet/per_bite",
            "magenta/default", "ms/parity_imos", "ms/default"),
  second = c("ms/parity", "ms/parity", "magenta/once", "fleet/dedup", "magenta/groups",
             "ms/parity", "ms/parity"),
  stringsAsFactors = FALSE)

#' @param root Repository root.
#' @return `effect_runs()`: every stored replicate value, with `run` = `model/config`.
#'   `effects()`: one row per effect and cell, with `d`, `se`, `ci_lo` and `ci_hi`
#'   (90%), and `EIR`.
#' @rdname effects
#' @export
effect_runs <- function(root = mc_root()) {
  d <- list.dirs(file.path(root, "data"), recursive = FALSE, full.names = TRUE)
  is <- function(prefix) d[startsWith(basename(d), prefix)]
  latest <- function(x) if (length(x)) x[order(vapply(x, function(p) as.character(yaml::read_yaml(file.path(p, "meta.yml"))$date), ""),
                                              decreasing = TRUE)][1]
  # magenta as it is, and the latest label of its other configurations
  other <- Filter(function(p) !is.null(yaml::read_yaml(file.path(p, "meta.yml"))$configs), is("magenta-"))
  other <- Filter(function(p) !"default" %in% yaml::read_yaml(file.path(p, "meta.yml"))$configs, other)
  labs <- basename(c(latest_label("magenta"), latest(other), latest_label("ms")))
  keep <- c("scenario", "model", "config", "rep", "metric", "band", "value")
  x <- do.call(rbind, lapply(labs, function(l) read_label(l, root = root)[keep]))
  x$config[x$model == "magenta"] <- magenta_config(x[x$model == "magenta", ])
  fl <- latest(is("fleet-"))
  if (!is.null(fl)) {
    f <- utils::read.csv(file.path(fl, "values.csv"), stringsAsFactors = FALSE)
    x <- rbind(x, data.frame(f[c("scenario", "model", "config")], rep = 1, f[c("metric", "band", "value")]))
  }
  x$run <- paste(x$model, x$config, sep = "/")
  x
}

#' @param runs Output of `effect_runs()`.
#' @param effects Rows of `EFFECTS`.
#' @rdname effects
#' @export
effects <- function(runs = effect_runs(), effects = EFFECTS) {
  grid <- utils::read.csv(file.path(mc_root(), "grid.csv"), stringsAsFactors = FALSE)
  out <- lapply(seq_len(nrow(effects)), function(i) {
    tr <- runs$scenario %in% grid$scenario[grid$group == "transmission"]
    a <- runs[tr & runs$run == effects$first[i], ]; b <- runs[tr & runs$run == effects$second[i], ]
    if (!nrow(a) || !nrow(b)) return(NULL)
    x <- compare_cells(a, b)
    x$se[is.na(x$se)] <- 0
    cbind(effect = effects$effect[i], x)
  })
  x <- do.call(rbind, out)
  z <- stats::qnorm(0.95)
  x$ci_lo <- x$d - z * x$se; x$ci_hi <- x$d + z * x$se
  x$EIR <- grid$EIR[match(x$scenario, grid$scenario)]
  x$effect <- factor(x$effect, intersect(effects$effect, x$effect))
  x[order(x$effect, x$metric, x$band, x$EIR), ]
}

#' @param x Output of `effects()`.
#' @param metric,band Metric and age bands to draw. With one metric and several bands,
#'   the bands are drawn against EIR in each panel.
#' @param tol Tolerance band drawn around zero, e.g. 0.03.
#' @param scales Passed to `facet_wrap()`.
#' @rdname effects
#' @export
plot_effects <- function(x, metric, band = "all", tol = NULL, scales = "free_y") {
  x <- x[x$metric == metric & x$band %in% band, ]
  x$band <- factor(x$band, band)
  p <- ggplot2::ggplot(x, ggplot2::aes(.data$EIR, 100 * .data$d))
  if (!is.null(tol)) p <- p + ggplot2::annotate("rect", xmin = min(x$EIR) / 1.5, xmax = max(x$EIR) * 1.5, ymin = -100 * tol, ymax = 100 * tol,
                                                fill = "grey85", alpha = 0.6)
  p <- p + ggplot2::geom_hline(yintercept = 0, colour = "grey50")
  if (length(band) > 1) {
    p <- p + ggplot2::geom_line(ggplot2::aes(colour = .data$band)) +
      ggplot2::geom_point(ggplot2::aes(colour = .data$band), size = 0.8) +
      ggplot2::scale_colour_viridis_d(name = "Age", end = 0.9)
  } else {
    p <- p + ggplot2::geom_line(colour = MODEL_COLOURS[["magenta"]]) +
      ggplot2::geom_pointrange(ggplot2::aes(ymin = 100 * .data$ci_lo, ymax = 100 * .data$ci_hi),
                               colour = MODEL_COLOURS[["magenta"]], size = 0.15)
  }
  p + ggplot2::scale_x_log10(breaks = sort(unique(x$EIR)), labels = as.character) +
    ggplot2::facet_wrap(~effect, ncol = 4, scales = scales, labeller = ggplot2::label_wrap_gen(28)) +
    ggplot2::labs(x = "EIR", y = "Difference (%)") +
    ggplot2::theme_bw(base_size = 10) + ggplot2::theme(legend.position = "bottom")
}

#' @param eir EIRs to tabulate.
#' @param metrics Whole-population metrics to tabulate, named by their column heading.
#' @return `effects_table()`: one row per effect and EIR, one column per metric,
#'   formatted as percentages.
#' @rdname effects
#' @export
effects_table <- function(x, eir = c(8, 64, 128),
                          metrics = c("Realised EIR" = "realised_eir", "PfPR 2-10" = "pfpr_2_10",
                                      "Infections" = "inf_all", "Clinical" = "clin_all", "Severe" = "sev_all")) {
  x <- x[x$band == "all" & x$EIR %in% eir & x$metric %in% metrics, ]
  x$txt <- ifelse(x$se > 0, sprintf("%+.1f (%+.1f, %+.1f)", 100 * x$d, 100 * x$ci_lo, 100 * x$ci_hi),
                  sprintf("%+.1f", 100 * x$d))
  w <- stats::reshape(x[c("effect", "EIR", "metric", "txt")], idvar = c("effect", "EIR"),
                      timevar = "metric", direction = "wide")
  w <- w[order(w$effect, w$EIR), ]
  out <- data.frame(Comparison = as.character(w$effect), EIR = w$EIR)
  for (m in names(metrics)) out[[m]] <- w[[paste0("txt.", metrics[[m]])]] %||% NA
  out$Comparison[duplicated(out$Comparison)] <- ""
  out
}
