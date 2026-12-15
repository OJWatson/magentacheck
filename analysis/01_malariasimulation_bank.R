# The malariasimulation bank: every scenario in grid.csv, in each malariasimulation
# configuration in params.yml, run on the DIDE cluster and summarised into
# data/ms-<version>/. Made once per malariasimulation release (or when the grid or the
# outputs change). Run interactively from the repo root, a section at a time, with the
# Malaria share mounted (~/.local/bin/mount-malaria).

library(hipercow)
devtools::load_all()
params <- yaml::read_yaml("params.yml")
grid <- read.csv("grid.csv", stringsAsFactors = FALSE)
repo <- getwd()
# the whole bank (NULL), or some groups and configurations in a label of their own, e.g.
# after a change to how a group is set up: list(suffix, groups, configs)
part <- NULL
# part <- list(suffix = "interventions", groups = "interventions", configs = "parity")
label <- paste0("ms-", params$versions$malariasimulation, if (!is.null(part)) paste0("-", part$suffix))
root <- file.path(params$cluster$share, label)

## 1. hipercow root on the share --------------------------------------------------
# Tasks read the copies of the run code, parameters and grid in the root. Don't redo
# this while tasks are running (Windows locks the package library).
dir.create(root, recursive = TRUE, showWarnings = FALSE)
file.copy(c("analysis/functions.R", "params.yml", "grid.csv"), root, overwrite = TRUE)
writeLines(c("repo::https://mrc-ide.r-universe.dev",
             paste0("mrc-ide/malariasimulation@v", params$versions$malariasimulation),
             paste0("OJWatson/magenta@", params$versions$magenta),
             "yaml"),
           file.path(root, "pkgdepends.txt"))
setwd(root)
hipercow_init(driver = params$cluster$driver, r_version = params$cluster$r_version)
dide_check()
hipercow_environment_create(name = "default", sources = "functions.R")
hipercow_provision()

## 2. Submit ---------------------------------------------------------------------
# One task per scenario, configuration and replicate, with seed seed_base + replicate
# + the configuration's offset. Runs whose result file is already on the share are
# skipped. Task ids are saved in the root as ids_<date>.rds.
jobs <- do.call(rbind, lapply(part$configs %||% names(params$malariasimulation_configs), function(cf) {
  g <- grid[grid$group %in% intersect(params$malariasimulation_configs[[cf]]$groups, part$groups %||% grid$group), ]
  rep <- sequence(g$reps)
  data.frame(scenario = rep(g$scenario, g$reps), model = "ms", config = cf, rep = rep,
             seed = rep(g$seed_base, g$reps) + rep + params$seed_offset[[cf]])
}))
done <- file.exists(file.path("results", sprintf("ms_%s_%s_rep%02d.rds", jobs$config, jobs$scenario, jobs$rep)))
jobs <- jobs[!done, ]
nrow(jobs)
b <- task_create_bulk_expr(run_task(scenario, model, config, rep, seed), jobs,
                           resources = hipercow_resources(cores = 1L, max_runtime = params$cluster$max_runtime))
saveRDS(list(bundle = b, jobs = jobs, submitted = Sys.time()), format(Sys.time(), "ids_%Y%m%d_%H%M.rds"))

## 3. Progress -------------------------------------------------------------------
table(hipercow_bundle_status(b))
# task_log_show(<task id>) for a failed task; resubmitting section 2 reruns only the
# runs with no result file.

## 4. Collect --------------------------------------------------------------------
# Summaries of every run into data/<label>/ (the raw rds stay on the share). A label of
# some groups lists them in meta.yml, and replaces those groups in the whole bank.
setwd(repo)
files <- list.files(file.path(root, "results"), "^ms_.*\\.rds$", full.names = TRUE)
tabs <- collect_runs(files)
ru <- tabs$runs
write_label(tabs, label, list(
  model = "malariasimulation", version = unique(ru$malariasimulation),
  installed = readLines(file.path(root, "pkgdepends.txt"))[2],
  configs = sort(unique(ru$config)), scenarios = sort(unique(ru$scenario)), runs = nrow(ru),
  N = sort(unique(ru$N)), years = unique(ru$years), window = WINDOW, source = root,
  date = substr(max(ru$finished), 1, 10), groups = part$groups))
