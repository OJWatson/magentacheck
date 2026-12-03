# Submits the grid for a label set up by cluster/setup.R, skipping runs whose result
# file exists. magenta runs every scenario; the bank runs every scenario in the parity
# configuration and the transmission group in the default configuration too. Each
# model draws its own seeds (offset from seed_base as in the final_140 sweeps), so the
# two sides' replicates are independent.
#   Rscript cluster/submit.R magenta-8a3e5ed [scenario ...]
args <- commandArgs(TRUE)
label <- args[1]
SHARE <- "/mnt/dide/Malaria/nas5_malaria/OJ/magentacheck"
root <- file.path(SHARE, label)
grid <- read.csv(file.path(root, "grid.csv"), stringsAsFactors = FALSE)
grid <- grid[grid$itn_cov == 0 & grid$irs_cov == 0 & grid$season == "perennial", ]  # not yet matched
if (length(args) > 1) grid <- grid[grid$scenario %in% args[-1], ]
SEED_OFFSET <- c(magenta = 0, parity = 10000, default = 5000)
reps <- function(g, model, config) {
  off <- SEED_OFFSET[[if (model == "magenta") "magenta" else config]]
  do.call(rbind, lapply(seq_len(nrow(g)), function(i) data.frame(
    scenario = g$scenario[i], model = model, config = config, rep = seq_len(g$reps[i]),
    seed = g$seed_base[i] + off + seq_len(g$reps[i]))))
}
jobs <- if (startsWith(label, "magenta-")) reps(grid, "magenta", NA) else
  rbind(reps(grid, "ms", "parity"), reps(grid[grid$group == "transmission", ], "ms", "default"))
tag <- ifelse(jobs$model == "magenta", "magenta", paste0("ms_", jobs$config))
done <- file.exists(file.path(root, "results", sprintf("%s_%s_rep%02d.rds", tag, jobs$scenario, jobs$rep)))
jobs <- jobs[!done, ]
if (!nrow(jobs)) stop("nothing to run")
library(hipercow)
b <- task_create_bulk_expr(run_task(scenario, model, config, rep, seed), jobs,
                           resources = hipercow_resources(cores = 1L, max_runtime = "24h"), root = root)
saveRDS(list(bundle = b, jobs = jobs, submitted = Sys.time()),
        file.path(root, format(Sys.time(), "ids_%Y%m%d_%H%M.rds")))
cat(nrow(jobs), "tasks submitted to", root, "\n")
