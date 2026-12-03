# Creates and provisions a hipercow root on the share for one label: a magenta commit
# (magenta-<sha7>) or a malariasimulation version for the bank (ms-<version>).
#   Rscript cluster/setup.R magenta 8a3e5ed3fafa0f67645204005703feb292610965
#   Rscript cluster/setup.R ms 3.0.0
# Run from the repo root with the share mounted (~/.local/bin/mount-malaria). Do not
# rerun for a label while its tasks are running (the library is locked on Windows).
args <- commandArgs(TRUE)
model <- args[1]; ref <- args[2]
SHARE <- "/mnt/dide/Malaria/nas5_malaria/OJ/magentacheck"
MS_BANK <- "v3.0.0"               # malariasimulation installed alongside magenta runs
MAGENTA_DEFAULT <- "master"       # magenta installed alongside bank runs (run code loads both)
label <- if (model == "magenta") paste0("magenta-", substr(ref, 1, 7)) else paste0("ms-", ref)
root <- file.path(SHARE, label)
dir.create(root, recursive = TRUE, showWarnings = FALSE)
file.copy(c("cluster/funs.R", "grid.csv"), root, overwrite = TRUE)
writeLines(c("repo::https://mrc-ide.r-universe.dev",
             paste0("OJWatson/magenta@", if (model == "magenta") ref else MAGENTA_DEFAULT),
             paste0("mrc-ide/malariasimulation@", if (model == "ms") paste0("v", ref) else MS_BANK)),
           file.path(root, "pkgdepends.txt"))
library(hipercow)
hipercow_init(root, driver = "dide-windows", r_version = "4.5.3")
stopifnot(dide_check())
hipercow_environment_create(name = "default", sources = "funs.R", root = root)
hipercow_provision(root = root)
cat("provisioned", root, "\n")
