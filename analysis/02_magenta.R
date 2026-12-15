# magenta at one commit: every scenario in grid.csv, run on the DIDE cluster with the
# same parameters as the bank and summarised into data/magenta-<sha7>/. This is the
# routine step for a new magenta commit. Run interactively from the repo root, a
# section at a time, with the Malaria share mounted (~/.local/bin/mount-malaria).

library(hipercow)
devtools::load_all()
params <- yaml::read_yaml("params.yml")
grid <- read.csv("grid.csv", stringsAsFactors = FALSE)
repo <- getwd()
# the commit to run: magenta's master now, or set a sha by hand
sha <- substr(system("git ls-remote https://github.com/OJWatson/magenta refs/heads/master", intern = TRUE), 1, 40)
# magenta as it is (NA), or a configuration in params.yml magenta_configs, in its own label
config <- NA
# grid.csv groups to run: every group in the configuration (NULL), or some, e.g. "interventions"
groups <- NULL
label <- paste0("magenta-", substr(sha, 1, 7), if (!is.na(config)) paste0("-", config))
root <- file.path(params$cluster$share, label)

## 1. hipercow root on the share --------------------------------------------------
# Tasks read the copies of the run code, parameters and grid in the root. Don't redo
# this while tasks are running (Windows locks the package library).
dir.create(root, recursive = TRUE, showWarnings = FALSE)
file.copy(c("analysis/functions.R", "params.yml", "grid.csv"), root, overwrite = TRUE)
writeLines(c("repo::https://mrc-ide.r-universe.dev",
             paste0("OJWatson/magenta@", sha),
             paste0("mrc-ide/malariasimulation@v", params$versions$malariasimulation),
             "yaml"),
           file.path(root, "pkgdepends.txt"))
setwd(root)
hipercow_init(driver = params$cluster$driver, r_version = params$cluster$r_version)
dide_check()
hipercow_environment_create(name = "default", sources = "functions.R")
hipercow_provision()

## 2. Submit ---------------------------------------------------------------------
# One task per scenario and replicate, with seed seed_base + replicate + the
# configuration's offset (0 for magenta as it is). Runs whose result file is already
# on the share are skipped. Task ids are saved in the root as ids_<date>.rds.
g <- if (is.na(config)) grid else grid[grid$group %in% params$magenta_configs[[config]]$groups, ]
if (!is.null(groups)) g <- g[g$group %in% groups, ]
rep <- sequence(g$reps)
jobs <- data.frame(scenario = rep(g$scenario, g$reps), model = "magenta", config = config, rep = rep,
                   seed = rep(g$seed_base, g$reps) + rep + params$seed_offset[[if (is.na(config)) "magenta" else config]])
tag <- ifelse(is.na(jobs$config), "magenta", paste0("magenta_", jobs$config))
done <- file.exists(file.path("results", sprintf("%s_%s_rep%02d.rds", tag, jobs$scenario, jobs$rep)))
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
# some groups lists them in meta.yml, and replaces those groups in the latest full label.
setwd(repo)
files <- list.files(file.path(root, "results"), "^magenta_.*\\.rds$", full.names = TRUE)
tabs <- collect_runs(files)
ru <- tabs$runs
write_label(tabs, label, list(
  model = "magenta", sha = unique(ru$magenta_sha),
  configs = sort(unique(ifelse(is.na(ru$config), "default", ru$config))),
  installed = readLines(file.path(root, "pkgdepends.txt"))[2],
  scenarios = sort(unique(ru$scenario)), runs = nrow(ru), N = sort(unique(ru$N)),
  years = unique(ru$years), window = WINDOW, source = root, date = substr(max(ru$finished), 1, 10),
  groups = groups))
