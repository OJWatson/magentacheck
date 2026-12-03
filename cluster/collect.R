# Summarises the result files of a label on the share into data/<label>/.
#   Rscript cluster/collect.R magenta-8a3e5ed
devtools::load_all(quiet = TRUE)
label <- commandArgs(TRUE)[1]
root <- file.path("/mnt/dide/Malaria/nas5_malaria/OJ/magentacheck", label)
files <- list.files(file.path(root, "results"), "\\.rds$", full.names = TRUE)
tabs <- collect_runs(files)
ru <- tabs$runs
ms <- startsWith(label, "ms-")
pk <- readLines(file.path(root, "pkgdepends.txt"))
write_label(tabs, label, list(
  model = if (ms) "malariasimulation" else "magenta",
  version = if (ms) unique(ru$malariasimulation) else NULL,
  sha = if (ms) NULL else unique(ru$magenta_sha),
  installed = grep(if (ms) "malariasimulation" else "magenta@", pk, value = TRUE),
  configs = if (ms) sort(unique(ru$config)) else NULL,
  scenarios = sort(unique(ru$scenario)), runs = nrow(ru), N = unique(ru$N), years = unique(ru$years),
  window = WINDOW, source = root, date = substr(max(ru$finished), 1, 10)))
cat(length(files), " runs collected into data/", label, "\n", sep = "")
