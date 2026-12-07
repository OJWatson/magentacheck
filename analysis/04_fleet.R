# fleet (pwinskill/fleet, the deterministic mean-field twin of malariasimulation) on the
# transmission group, with `bite_dedup` 1 (one infection draw per bitten person-day, as
# malariasimulation) and 0 (every bite infects, as magenta), from the parity parameters.
# Writes data/fleet-<version>/. fleet is installed in its own library (FLEET_LIB) so that
# its malariasimulation dependency does not replace the 3.0.0 used here.

## 1. Set up ----------------------------------------------------------------------
# install.packages("pwinskill/fleet", lib = Sys.getenv("FLEET_LIB"))   # in a fresh R, once
.libPaths(c(Sys.getenv("FLEET_LIB", "~/R/fleet-lib"), .libPaths()))
library(fleet)
devtools::load_all()
source("analysis/functions.R")
params <- yaml::read_yaml("params.yml")
grid <- read.csv("grid.csv", stringsAsFactors = FALSE)
sc <- grid[grid$group == "transmission", ]
N <- 100000
days <- (WINDOW[1] * 365 + 1):(WINDOW[2] * 365)
hi <- c(BANDS_LO[-1] - 1, age_max)
sfx <- paste0("_", BANDS_LO, "_", hi)

## 2. Run -------------------------------------------------------------------------
# Deterministic, so one run per scenario and setting. Rates are per person-year over the
# window; realised EIR is the mean of fleet's EIR column (per person-year, as set).
# PfPR 2-10 is the detectable share of the 2-5 and 5-10 bands.
one <- function(i, dedup) {
  p <- malsim_params(sc[i, ], N, "parity")
  p$bite_dedup <- dedup
  d <- run_simulation_ode(max(days), p)[days, ]
  by_band <- function(pre) colSums(d[paste0(pre, sfx)])
  pd <- by_band("n_age")
  inf <- 365 * by_band("n_inc") / pd
  clin <- 365 * by_band("n_inc_clinical") / pd
  data.frame(scenario = sc$scenario[i], model = "fleet", config = c("dedup", "per_bite")[2 - dedup],
             metric = c("realised_eir", "inf_all", "clin_all", "pfpr_2_10",
                        rep("inf_age", length(BAND_NAMES)), rep("clin_age", length(BAND_NAMES))),
             band = c(rep("all", 4), BAND_NAMES, BAND_NAMES),
             value = c(mean(d$EIR), 365 * sum(by_band("n_inc")) / sum(pd),
                       365 * sum(by_band("n_inc_clinical")) / sum(pd),
                       sum(by_band("n_detect_lm")[3:4]) / sum(pd[3:4]), inf, clin))
}
res <- do.call(rbind, lapply(seq_len(nrow(sc)), function(i) rbind(one(i, 1), one(i, 0))))
res$value <- signif(res$value, 6)

## 3. Write -----------------------------------------------------------------------
version <- as.character(packageVersion("fleet"))
dir <- file.path("data", paste0("fleet-", version))
dir.create(dir, showWarnings = FALSE)
write.csv(res, file.path(dir, "values.csv"), row.names = FALSE)
yaml::write_yaml(list(model = "fleet", version = version,
                      installed = paste0("pwinskill/fleet@", substr(packageDescription("fleet")$RemoteSha, 1, 7)),
                      malariasimulation = params$versions$malariasimulation,
                      configs = c(dedup = "bite_dedup = 1, malariasimulation's one draw per bitten person-day",
                                  per_bite = "bite_dedup = 0, every bite infects"),
                      scenarios = sc$scenario, N = N, window = WINDOW,
                      date = as.character(Sys.Date())),
                 file.path(dir, "meta.yml"))
