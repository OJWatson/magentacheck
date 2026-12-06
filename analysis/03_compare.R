# Compares magenta at one commit with the bank: the scoreboard (README.md and
# report/scoreboard.csv) and the evidence site, from the summaries in data/. Run
# interactively from the repo root after 02_magenta.R (and 01 if the bank changed).

devtools::load_all()

## 1. Scoreboard -----------------------------------------------------------------
# The most recent magenta label in data/ against the most recent bank; pass a label,
# e.g. write_scoreboard("magenta-39ecde5"), for another commit.
ev <- write_scoreboard()

## 2. Evidence site --------------------------------------------------------------
# vignettes/evidence.Rmd: one section per claim with its figures. Check it locally,
# then publish to the gh-pages branch (served at ojwatson.github.io/magentacheck).
pkgdown::build_site()
pkgdown::deploy_to_branch(install = TRUE)
