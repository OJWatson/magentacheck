# Evaluates the register for one magenta label against the bank, writes
# report/scoreboard.csv and the scoreboard block in README.md.
#   Rscript report/make_scoreboard.R [magenta-<sha>] [--check]
# The label defaults to the most recent magenta run under data/. With --check nothing
# is written and it stops if either file is stale.
devtools::load_all(quiet = TRUE)
EVIDENCE <- "https://ojwatson.github.io/magentacheck/articles/evidence.html"
args <- commandArgs(TRUE)
check <- "--check" %in% args
label <- setdiff(args, "--check")
ev <- if (length(label)) evaluate_claims(candidate = label) else evaluate_claims()

lb <- attr(ev, "labels")
sb <- cbind(candidate = lb[["candidate"]], reference = lb[["reference"]], config = lb[["config"]],
            ev[c("id", "section", "status", "measured")])
f <- "report/scoreboard.csv"
old <- if (file.exists(f)) utils::read.csv(f, stringsAsFactors = FALSE) else NULL
stale_csv <- !isTRUE(all.equal(old, sb, check.attributes = FALSE))
stale_readme <- replace_block("README.md", "scoreboard", scoreboard_md(ev, link_prefix = EVIDENCE), write = !check)
if (!check && stale_csv) utils::write.csv(sb, f, row.names = FALSE)

for (i in seq_len(nrow(ev))) cat(sprintf("%-9s %-20s %s\n", toupper(ev$status[i]), ev$id[i], ev$measured[i]))
if (check && (stale_csv || stale_readme)) {
  stop("stale: ", paste(c("report/scoreboard.csv", "README.md")[c(stale_csv, stale_readme)], collapse = ", "))
}
