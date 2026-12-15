# Run code for one scenario of one model. Sourced by the hipercow environment of each
# label (01_malariasimulation_bank.R, 02_magenta.R), from a copy of this file,
# params.yml and grid.csv in the hipercow root. Each task writes one rds holding
# per-period counts and end-of-period snapshots by age band.

suppressPackageStartupMessages({
  library(magenta)
  library(malariasimulation)
})

PARAMS <- yaml::read_yaml("params.yml")
CHUNK <- as.integer(PARAMS$output$period_days)
age_max <- PARAMS$output$max_age * 365
age_05 <- 5 * 365
BANDS_LO <- unlist(PARAMS$output$age_bands) * 365
BAND_NAMES <- c(paste(head(PARAMS$output$age_bands, -1), PARAMS$output$age_bands[-1], sep = "-"),
                paste0(tail(PARAMS$output$age_bands, 1), "+"))
band_of <- function(age_days) {
  factor(BAND_NAMES[findInterval(age_days, BANDS_LO)], levels = BAND_NAMES)
}
# discrete-day mean sojourn of floor(Exp(mean d)) + 1
disc_mean <- function(d) 1 / (1 - exp(-1 / d))

# pipeline(update_save = TRUE) calls simulation_R(pl, seed = seed) for every chunk,
# which re-runs set.seed(seed) each chunk. Wrap it so each chunk gets its own seed.
.seed_env <- new.env()
.seed_env$n <- 0L
.orig_sim_R <- magenta:::simulation_R
.wrapped_sim_R <- function(param_list, seed) {
  .seed_env$n <- .seed_env$n + 1L
  .orig_sim_R(param_list, seed = seed + 1000003L * .seed_env$n)
}
utils::assignInNamespace("simulation_R", .wrapped_sim_R, "magenta")

mpl_default <- model_param_list_create()
magenta_sha <- function() {
  s <- utils::packageDescription("magenta")$RemoteSha
  if (is.null(s)) NA_character_ else s
}

band_means <- function(band, df) {
  out <- as.data.frame(lapply(df, function(x) as.numeric(tapply(x, band, mean))))
  out$n <- as.numeric(table(band))
  out$band <- levels(band)
  out
}

# Rainfall profile from params.yml. magenta takes the same coefficients (a0 = g0,
# a = g, b = h) and theta_c, the yearly mean of the curve floored at 0.001, which is
# malariasimulation's normalising constant (as magenta::site_seasonality()).
season_ms <- function(name) {
  s <- PARAMS$seasonality[[name]]
  list(g0 = s$g0, g = unlist(s$g), h = unlist(s$h))
}
season_magenta <- function(name) {
  s <- season_ms(name)
  w <- 2 * pi * (1:365) / 365
  r <- s$g0 + rowSums(sapply(1:3, function(i) s$g[i] * cos(i * w) + s$h[i] * sin(i * w)))
  c(a0 = s$g0, a1 = s$g[1], a2 = s$g[2], a3 = s$g[3], b1 = s$h[1], b2 = s$h[2], b3 = s$h[3],
    theta_c = mean(pmax(r, 0.001)))
}

# Nets and spraying from params.yml, set up in malariasimulation as magenta models them.
# magenta's deterministic model, which gives its individual model the mosquito death and
# feeding rates, density and Q, keeps a fixed share of people covered, with net efficacy
# at its mean over a net life (constant clock) and spraying renewed yearly.
NET <- with(PARAMS$nets, list(dn0 = dn0, rn = rn, rnm = rnm, gamman = gamman_years * 365,
                              life = life_years * 365))
NET$mean_decay <- with(NET, (1 - exp(-life / gamman)) / (life / gamman))
SPRAY <- PARAMS$spraying
PHI <- unlist(PARAMS$phi)

# The same people covered in every round, as in magenta.
malsim_correlations <- function(p) {
  cr <- get_correlation_parameters(p)
  for (int in c("bednets", "spraying")) if (isTRUE(p[[int]])) cr$inter_round_rho(int, 1)
  cr
}

# Treatment coverage in each year: ft, changing to ft_after from int_year if set.
ft_by_year <- function(sc) {
  ft <- rep(sc$ft, sc$years)
  if (!is.na(sc$ft_after)) ft[seq_len(sc$years) > sc$int_year] <- sc$ft_after
  ft
}

# ---------------------------------------------------------------- magenta ---

magenta_snapshot <- function(lg, st, mpl, t_now) {
  if (!is.null(lg)) {
    ages <- lg$Ages; is <- lg$InfectionStates
    imm <- data.frame(IB = lg$IB, ICA = lg$ICA, ICM = lg$ICM, ID = lg$ID,
                      IVA = lg$IVA, IVM = lg$IVM)
  } else {
    pl <- st$population_List
    ages <- pl$Ages; is <- pl$Infection_States
    imm <- data.frame(IB = pl$IB, ICA = pl$ICA, ICM = pl$ICM, ID = pl$ID,
                      IVA = pl$IVA, IVM = pl$IVM)
  }
  N <- length(ages)
  band <- band_of(ages)
  fd <- magenta:::fd(ages, mpl$fD0, mpl$aD, mpl$gammaD)
  q <- mpl$d1 + (1 - mpl$d1) / (1 + fd * (imm$ID / mpl$ID0)^mpl$kD)
  psi <- 1 - mpl$rho * exp(-ages / mpl$a0)
  per <- data.frame(S = is == 0, D = is == 1, A = is == 2, U = is == 3,
                    T = is == 4, P = is == 5)
  per$prev_micro <- per$D + per$T + per$A * q
  per$prev_any <- per$D + per$A + per$U + per$T
  per <- cbind(per, imm)
  per$b_inf <- mpl$b0 * (mpl$b1 + (1 - mpl$b1) / (1 + (imm$IB / mpl$IB0)^mpl$kB))
  per$phi_clin <- mpl$phi0 * (mpl$phi1 + (1 - mpl$phi1) /
                    (1 + ((imm$ICA + imm$ICM) / mpl$IC0)^mpl$kC))
  fv_ <- 1 - (1 - mpl$fV0) / (1 + (ages / mpl$aV)^mpl$gammaV)
  per$theta_sev <- mpl$theta0 * (mpl$theta1 + (1 - mpl$theta1) /
                    (1 + fv_ * ((ifelse(imm$IVA > 0, imm$IVA + 0.5, imm$IVA) + imm$IVM) / mpl$IV0)^mpl$kV))
  per$q_det <- q
  out <- list(N = N, omega = mean(psi), t = t_now)
  if (!is.null(st)) {
    # human-to-mosquito infectivity with magenta's 12.5-day gametocyte lag
    pl <- st$population_List
    ev <- st$populations_event_and_strains_List
    pi_ <- pl$Zetas * psi
    tt <- t_now - 1
    lag_s <- floor(mpl$delayGam); lag_l <- ceiling(mpl$delayGam)
    w <- mpl$delayGam - lag_s
    hd <- ev$State_history_days; hs <- ev$State_history_states
    lagged <- function(day) {
      vapply(seq_len(N), function(i) {
        d <- hd[[i]]
        if (length(d) == 0) return(as.integer(is[i]))
        as.integer(hs[[i]][max(1L, sum(d <= day))])
      }, integer(1))
    }
    s12 <- lagged(tt - lag_s); s13 <- lagged(tt - lag_l)
    cA <- mpl$cU + (mpl$cD - mpl$cU) * q^mpl$gamma1
    cfun <- function(s) ifelse(s == 1, mpl$cD, ifelse(s == 2, cA,
                        ifelse(s == 3, mpl$cU, ifelse(s == 4, mpl$cT, 0))))
    acq <- ev$Strain_day_of_acquisition_vectors
    cacq <- ev$Cleared_strain_day_of_acquisition_vectors
    cday <- ev$Cleared_strain_days
    gam <- vapply(seq_len(N), function(i) {
      any(unlist(acq[[i]]) <= tt - lag_s) ||
        any(unlist(cacq[[i]]) <= tt - lag_s & unlist(cday[[i]]) > tt - lag_l)
    }, logical(1))
    p_lag <- gam * ((1 - w) * cfun(s12) + w * cfun(s13))
    out$kappa_lag <- sum(pi_ * p_lag) / sum(pi_)
    out$mean_zeta <- mean(pl$Zetas)
    sc <- st$scourge_List
    on <- !sc$Mosquito_Off_Season
    out$mos_n <- sum(on)
  }
  out$by_band <- band_means(band, per)
  out
}

magenta_period <- function(lg, mpl) {
  n <- length(lg$Ages); tr <- lg$Treatments
  data.frame(days = lg$Log_Counter,
             bites = tr$daily_bite_counters, inf_bites = tr$daily_infectious_bite_counters,
             inc_all = lg$Incidence / n,
             inc_05 = lg$Incidence_05 / sum(lg$Ages <= age_05),
             sev_all = lg$Severe / n, sev_05 = lg$Severe_05 / sum(lg$Ages <= age_05),
             S = lg$S, D = lg$D, A = lg$A, U = lg$U, T = lg$T, P = lg$P,
             Mos_S = lg$Mosquitoes$Mos_S, Mos_E = lg$Mosquitoes$Mos_E,
             Mos_I = lg$Mosquitoes$Mos_I)
}

# Counts by age band over the period (the loggers hold daily means by band).
magenta_bands <- function(lg) {
  d <- lg$Log_Counter
  data.frame(band = BAND_NAMES, person_days = d * lg$N_by_age, inc_inf = d * lg$Infections_by_age,
             inc_clin = d * lg$Clinical_by_age, inc_sev = d * lg$Severe_by_age,
             treated = d * lg$Treated_by_age)
}

run_magenta <- function(sc, seed, N, years, config = NA, chunk = CHUNK) {
  mpl <- model_param_list_create()
  hk <- magenta:::housekeeping_list_create(quiet = TRUE, quiet_test = TRUE, cluster = TRUE,
                                          age_band_breaks = unlist(PARAMS$output$age_bands))
  args <- list(EIR = sc$EIR, N = N, years = years, ft = ft_by_year(sc), num_loci = 2, seed = seed,
               housekeeping_list = hk)
  if (!is.na(config)) args <- c(args, PARAMS$magenta_configs[[config]]$options)
  if (sc$season != "perennial") args$seasonality <- season_magenta(sc$season)
  if (sc$itn_cov > 0 || sc$irs_cov > 0) {
    on <- as.numeric(seq_len(years) > sc$int_year)
    args <- c(args, list(itn_cov = sc$itn_cov * on, irs_cov = sc$irs_cov * on,
                         d_ITN0 = NET$dn0, r_ITN0 = NET$rn, r_ITN1 = NET$rnm,
                         itn_half_life = NET$gamman * log(2), ITN_interval = NET$life,
                         itn_decay_clock = "constant",
                         bites_Bed = PHI[["bednets"]], bites_Indoors = PHI[["indoors"]]))
  }
  .seed_env$n <- 0L
  st0 <- do.call(pipeline, c(args, list(set_up_only = TRUE, full_save = TRUE)))
  snaps <- list(magenta_snapshot(NULL, st0, mpl, 0L))
  rm(st0); gc()
  save_fn <- function(res, i, sim.out, mpl, num_loci) {
    pl2 <- magenta:::param_list_simulation_get_create(statePtr = sim.out$Ptr)
    st <- magenta:::simulation_R(pl2, seed = seed)
    res[[i]] <- list(period = magenta_period(sim.out$Loggers, mpl), bands = magenta_bands(sim.out$Loggers),
                     snap = magenta_snapshot(sim.out$Loggers, st, mpl,
                                             st$parameters_List$g_current_time))
    res
  }
  .seed_env$n <- 0L
  out <- do.call(pipeline, c(args, list(update_save = TRUE, update_length = chunk,
                                        update_save_func = save_fn)))
  k <- length(out)
  lgk <- out[[k]]$Loggers
  out[[k]] <- list(period = magenta_period(lgk, mpl), bands = magenta_bands(lgk),
                   snap = magenta_snapshot(lgk, NULL, mpl, chunk * k))
  list(model = "magenta", config = config, EIR = sc$EIR, seed = seed, N = N,
       snaps = c(snaps, lapply(out[seq_len(k)], `[[`, "snap")),
       periods = do.call(rbind, lapply(out[seq_len(k)], `[[`, "period")),
       period_bands = do.call(rbind, lapply(seq_len(k), function(i) cbind(out[[i]]$bands, period = i))))
}

# ------------------------------------------------------- malariasimulation ---

# One of the configurations in params.yml. All of them set the parameters
# malariasimulation rounds to magenta's values.
malsim_params <- function(sc, N, config = "parity") {
  cf <- PARAMS$malariasimulation_configs[[config]]
  mn <- BANDS_LO; mx <- c(BANDS_LO[-1] - 1, age_max)
  mp <- mpl_default
  r <- list(human_population = N,
            average_age = 1 / mp$eta, du = 1 / mp$rU, cd = mp$cD, cu = mp$cU, ct = mp$cT,
            ad = mp$aD, b0 = mp$b0, ib0 = mp$IB0, kb = mp$kB, ub = mp$uB,
            phi0 = mp$phi0, phi1 = mp$phi1, uc = mp$uCA)
  if (sc$season != "perennial") r <- c(r, list(model_seasonality = TRUE), season_ms(sc$season))
  if (cf$individual_mosquitoes) r$individual_mosquitoes <- TRUE
  for (v in c("prevalence", "incidence", "clinical_incidence", "severe_incidence", "age_group",
              "ib", "id", "ica", "iva", "icm", "ivm")) {
    r[[paste0(v, "_rendering_min_ages")]] <- mn
    r[[paste0(v, "_rendering_max_ages")]] <- mx
  }
  p <- get_parameters(r)
  al <- AL_params; al[1] <- 1
  if (cf$prophylaxis == "magenta") { al[3] <- 1; al[4] <- 30.5 }
  p <- set_drugs(p, list(al))
  if (is.na(sc$ft_after)) {
    p <- set_clinical_treatment(p, 1, 1, sc$ft)
  } else {
    p <- set_clinical_treatment(p, 1, c(1, sc$int_year * 365 + 1), c(sc$ft, sc$ft_after))
  }
  if (cf$age_cap) {
    p <- set_demography(p, agegroups = age_max, timesteps = 0, deathrates = matrix(mp$eta, 1, 1))
  }
  start <- sc$int_year * 365 + 1
  if (sc$itn_cov > 0) {      # once, kept for good, at magenta's mean efficacy with no decay
    m <- NET$mean_decay
    p <- set_bednets(p, timesteps = start, coverages = sc$itn_cov, retention = 1e9,
                     dn0 = matrix(NET$dn0 * m, 1, 1), rn = matrix(NET$rnm + (NET$rn - NET$rnm) * m, 1, 1),
                     rnm = matrix(NET$rnm, 1, 1), gamman = 1e9)
  }
  if (sc$irs_cov > 0) {      # yearly rounds from the end of int_year
    rounds <- start + 365 * (seq_len(sc$years - sc$int_year) - 1)
    n <- length(rounds)
    p <- do.call(set_spraying, c(list(p, timesteps = rounds, coverages = rep(sc$irs_cov, n)),
                                 lapply(SPRAY, matrix, nrow = n, ncol = 1)))
  }
  set_equilibrium(p, sc$EIR)
}

malsim_snapshot <- function(state, p) {
  v <- state$individual$variables
  t <- state$timesteps
  N <- p$human_population
  is <- integer(N)
  cats <- c(S = 0L, D = 1L, A = 2L, U = 3L, Tr = 4L)
  for (k in names(cats)) is[v$state[[k]]] <- cats[[k]]
  ages <- t - v$birth
  band <- band_of(ages)
  psi <- 1 - p$rho * exp(-ages / p$a0)
  pi_ <- v$zeta * psi
  fd <- 1 - (1 - p$fd0) / (1 + (ages / p$ad)^p$gammad)
  q <- p$d1 + (1 - p$d1) / (1 + fd * (v$id / p$id0)^p$kd)
  per <- data.frame(S = is == 0, D = is == 1, A = is == 2, U = is == 3,
                    T = is == 4, P = FALSE)
  per$prev_micro <- per$D + per$T + per$A * q
  per$prev_any <- per$D + per$A + per$U + per$T
  per$IB <- v$ib; per$ICA <- v$ica; per$ICM <- v$icm; per$ID <- v$id
  per$IVA <- v$iva; per$IVM <- v$ivm
  per$b_inf <- p$b0 * (p$b1 + (1 - p$b1) / (1 + (v$ib / p$ib0)^p$kb))
  per$phi_clin <- p$phi0 * (p$phi1 + (1 - p$phi1) / (1 + ((v$ica + v$icm) / p$ic0)^p$kc))
  fv_ <- 1 - (1 - p$fv0) / (1 + (ages / p$av)^p$gammav)
  per$theta_sev <- p$theta0 * (p$theta1 + (1 - p$theta1) /
                    (1 + fv_ * ((ifelse(v$iva > 0, v$iva + 0.5, v$iva) + v$ivm) / p$iv0)^p$kv))
  per$q_det <- q
  list(N = N, omega = mean(psi), t = t, kappa_now = sum(pi_ * v$infectivity) / sum(pi_),
       mean_zeta = mean(v$zeta), by_band = band_means(band, per))
}

malsim_period <- function(d, p) {
  a <- p$Q0 * p$blood_meal_rates
  inc <- function(pre) {
    cols <- grep(paste0("^", pre, "_[0-9]"), names(d), value = TRUE)
    sapply(cols, function(cc) sum(d[[cc]]))
  }
  # adult mosquitoes: the ODE total, or the individuals in each state
  tm <- if (is.null(d$total_M_gamb)) d$Sm_gamb_count + d$Pm_gamb_count + d$Im_gamb_count else d$total_M_gamb
  out <- data.frame(days = nrow(d),
    EIR_adult = 365 * mean(d$EIR_gamb) / p$human_population,
    FOIM = mean(d$FOIM_gamb), kappa_lag = mean(d$FOIM_gamb) / a, a = a,
    total_M = mean(tm), Im = mean(d$Im_gamb_count),
    S = mean(d$S_count), D = mean(d$D_count), A = mean(d$A_count),
    U = mean(d$U_count), T = mean(d$Tr_count), n_infections = sum(d$n_infections),
    n_treated = sum(d$n_treated))
  bb <- data.frame(band = BAND_NAMES, person_days = as.numeric(inc("n_age")),
    inc_inf = as.numeric(inc("n_inc")), inc_clin = as.numeric(inc("n_inc_clinical")),
    inc_sev = as.numeric(inc("n_inc_severe")),
    detect_lm = as.numeric(inc("n_detect_lm")))
  list(period = out, by_band = bb)
}

run_malsim <- function(sc, seed, N, years, config = "parity", chunk = CHUNK) {
  set.seed(seed)
  p <- malsim_params(sc, N, config)
  r <- run_resumable_simulation(1, p, correlations = malsim_correlations(p))
  snaps <- list(malsim_snapshot(r$state, p))
  per1 <- malsim_period(r$data, p)
  periods <- list(per1$period); bands <- list(cbind(per1$by_band, period = 0L))
  ends <- seq(chunk, years * 365, by = chunk)
  st <- r$state
  for (i in seq_along(ends)) {
    r <- run_resumable_simulation(ends[i], p, correlations = malsim_correlations(p), initial_state = st,
                                  restore_random_state = TRUE)
    st <- r$state
    d <- r$data[r$data$timestep > (if (i == 1) 1 else ends[i - 1]), ]
    pp <- malsim_period(d, p)
    periods[[i + 1]] <- pp$period
    bands[[i + 1]] <- cbind(pp$by_band, period = i)
    snaps[[i + 1]] <- malsim_snapshot(st, p)
  }
  list(model = "malariasimulation", config = config,
       EIR = sc$EIR, seed = seed, N = N, snaps = snaps,
       periods = do.call(rbind, periods), period_bands = do.call(rbind, bands))
}

# ------------------------------------------------------------------ tasks ---

# one task: scenario id from grid.csv (in the hipercow root), model "magenta" or "ms"
run_task <- function(scenario, model, config, rep, seed, out_dir = "results") {
  dir.create(out_dir, showWarnings = FALSE, recursive = TRUE)
  grid <- utils::read.csv("grid.csv", stringsAsFactors = FALSE)
  sc <- as.list(grid[grid$scenario == scenario, ])
  tag <- if (model != "magenta") paste0("ms_", config) else if (is.na(config)) "magenta" else paste0("magenta_", config)
  f <- file.path(out_dir, sprintf("%s_%s_rep%02d.rds", tag, scenario, rep))
  st <- system.time(res <- if (model == "magenta") run_magenta(sc, seed, sc$N, sc$years, config)
                           else run_malsim(sc, seed, sc$N, sc$years, config))
  res$scenario <- scenario; res$rep <- rep
  res$elapsed <- st[["elapsed"]]; res$host <- Sys.info()[["nodename"]]; res$finished <- Sys.time()
  res$versions <- c(magenta = as.character(packageVersion("magenta")), magenta_sha = magenta_sha(),
                    malariasimulation = as.character(packageVersion("malariasimulation")))
  saveRDS(res, f)
  list(file = f, elapsed = st[["elapsed"]])
}
