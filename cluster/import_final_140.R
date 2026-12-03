# Seeds the share roots from the magenta_equivalence sweeps: malariasimulation 3.0.0
# (parity and default configs) from final_140 into ms-3.0.0, magenta 8a3e5ed from
# final_140b into magenta-8a3e5ed, renamed and tagged as cluster/funs.R writes them.
# Then: Rscript cluster/collect.R ms-3.0.0; Rscript cluster/collect.R magenta-8a3e5ed
SHARE <- "/mnt/dide/Malaria/nas5_malaria/OJ/magentacheck"
src <- "/mnt/dide/Malaria/nas5_malaria/OJ/magenta_equivalence"
import <- function(from, pattern, label, versions) {
  out <- file.path(SHARE, label, "results")
  dir.create(out, recursive = TRUE, showWarnings = FALSE)
  file.copy(file.path(src, from, "pkgdepends.txt"), file.path(SHARE, label))
  for (f in list.files(file.path(src, from, "results"), pattern, full.names = TRUE)) {
    r <- readRDS(f)
    r$scenario <- paste0("eir", r$EIR)          # all perennial, ft 0.4
    r$versions <- versions
    r$finished <- file.mtime(f)
    tag <- c(magenta = "magenta", malariasimulation_p25 = "ms_parity", malariasimulation = "ms_default")[[r$model]]
    saveRDS(r, file.path(out, sprintf("%s_%s_rep%02d.rds", tag, r$scenario, r$rep)))
  }
}
import("final_140", "^malariasimulation", "ms-3.0.0",
       c(magenta = "1.4.0", magenta_sha = "1d424e6", malariasimulation = "3.0.0"))
import("final_140b", "^magenta_", "magenta-8a3e5ed",
       c(magenta = "1.4.0", magenta_sha = "8a3e5ed3fafa0f67645204005703feb292610965", malariasimulation = "3.0.0"))
