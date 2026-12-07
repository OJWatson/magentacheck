# fleet (pwinskill/fleet, the deterministic mean-field twin of malariasimulation) over the
# whole grid, from malariasimulation's parity parameters, with its default infection draw
# (`bite_dedup` 1, one per bitten person-day). Writes data/fleet-<version>/.
# fleet is installed in its own library (FLEET_LIB) so that its malariasimulation
# dependency does not replace the 3.0.0 used here.

## 1. Set up ----------------------------------------------------------------------
# install.packages("pwinskill/fleet", lib = Sys.getenv("FLEET_LIB"))   # in a fresh R, once
.libPaths(c(Sys.getenv("FLEET_LIB", "~/R/fleet-lib"), .libPaths()))
library(fleet)
devtools::load_all()
source("analysis/functions.R")
params <- yaml::read_yaml("params.yml")
sc <- read.csv("grid.csv", stringsAsFactors = FALSE)
hi <- c(BANDS_LO[-1] - 1, age_max)
sfx <- paste0("_", BANDS_LO, "_", hi)

## 2. Run -------------------------------------------------------------------------
# Deterministic, so one run per scenario. Metrics from the daily rows `r` of a run: rates
# are per person-year, realised EIR is the mean of fleet's EIR column, PfPR 2-10 and
# prevalence by age are the detectable share (microscopy) of the age bands. Treated is
# clinical cases times the day's ft (fleet has no treatment count).
metrics <- function(d, r, by_age = FALSE) {
  s <- function(pre) colSums(d[r, paste0(pre, sfx)])
  pd <- s("n_age"); inf <- s("n_inc"); clin <- s("n_inc_clinical"); sev <- s("n_inc_severe")
  det <- s("n_detect_lm")
  rate <- function(x, i = seq_along(x)) 365 * sum(x[i]) / sum(pd[i])
  out <- data.frame(metric = c("realised_eir", "pfpr_2_10", "inf_all", "clin_all", "clin_u5",
                               "sev_all", "sev_u5", "treated_all"), band = "all",
                    value = c(mean(d$EIR[r]), sum(det[3:4]) / sum(pd[3:4]), rate(inf), rate(clin),
                              rate(clin, 1:3), rate(sev), rate(sev, 1:3),
                              365 * sum(d$ft[r] * rowSums(d[r, paste0("n_inc_clinical", sfx)])) / sum(pd)))
  if (!by_age) return(out)
  rbind(out, data.frame(metric = rep(c("inf_age", "clin_age", "sev_age", "prev_micro"), each = length(BAND_NAMES)),
                        band = BAND_NAMES, value = c(365 * inf / pd, 365 * clin / pd, 365 * sev / pd, det / pd)))
}
one <- function(i) {
  N <- as.numeric(sc$N[i])
  d <- run_simulation_ode(sc$years[i] * 365, malsim_params(sc[i, ], N, "parity"))
  id <- data.frame(scenario = sc$scenario[i], model = "fleet", config = "default")
  chunks <- split(seq_len(nrow(d)), ceiling(seq_len(nrow(d)) / CHUNK_DAYS))
  k <- seq_along(chunks)
  ts <- do.call(rbind, lapply(k, function(j) cbind(chunk = j, year = (j - 0.5) * CHUNK_DAYS / 365,
                                                  metrics(d, chunks[[j]])[c("metric", "value")])))
  list(values = cbind(id, metrics(d, (WINDOW[1] * 365 + 1):(WINDOW[2] * 365), by_age = TRUE)),
       timeseries = cbind(id, rep = 1, seed = NA, ts))
}
t0 <- Sys.time()
out <- lapply(seq_len(nrow(sc)), one)
message("fleet run time: ", format(round(difftime(Sys.time(), t0, units = "mins"), 1)))
res <- do.call(rbind, lapply(out, `[[`, "values"))
ts <- do.call(rbind, lapply(out, `[[`, "timeseries"))
res$value <- signif(res$value, 6)
ts$value <- signif(ts$value, 6)

## 3. Write -----------------------------------------------------------------------
version <- as.character(packageVersion("fleet"))
dir <- file.path("data", paste0("fleet-", version))
dir.create(dir, showWarnings = FALSE)
write.csv(res, file.path(dir, "values.csv"), row.names = FALSE)
write.csv(ts, gzfile(file.path(dir, "timeseries.csv.gz")), row.names = FALSE)
yaml::write_yaml(list(model = "fleet", version = version,
                      installed = paste0("pwinskill/fleet@", substr(packageDescription("fleet")$RemoteSha, 1, 7)),
                      malariasimulation = params$versions$malariasimulation,
                      configs = c(default = "bite_dedup = 1, malariasimulation's one draw per bitten person-day"),
                      scenarios = sc$scenario, N = unique(as.numeric(sc$N)), window = WINDOW,
                      date = as.character(Sys.Date())),
                 file.path(dir, "meta.yml"))

## 4. Check -----------------------------------------------------------------------
# Relative reduction from before to after the interventions (as claim intervention-impact)
iv <- ts[ts$scenario %in% sc$scenario[sc$group == "interventions"], ]
red <- reduction(iv[iv$metric %in% c("pfpr_2_10", "clin_all", "clin_u5", "sev_all"), ],
                 pre = c(2, 5), post = c(7, 10))
print(reshape(red, idvar = "scenario", timevar = "metric", direction = "wide"), digits = 3)
