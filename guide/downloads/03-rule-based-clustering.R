# Run from the directory containing data/.

profiles <- read.csv('data/alaska-cvr-ordering-profiles.csv')
candidates <- c('Begich', 'Bye', 'Palin', 'Peltola')
orderings <- as.matrix(profiles[paste0('rank', 1:4)])
head(profiles)

classify_ballot <- function(row) {
  ord <- unique(row[row > 0L])
  if (!length(ord)) return("No named candidate")
  positions <- match(c(1L, 3L), ord)  # Begich and Palin
  if (all(!is.na(positions)) && abs(diff(positions)) > 1L) {
    return("Crossover ranking")
  }
  if (ord[1L] %in% c(1L, 3L)) return("Partisan ranking (Republican)")
  "Partisan ranking (non-Republican)"
}
profiles$cluster <- apply(orderings, 1, classify_ballot)
counts <- tapply(profiles$n, profiles$cluster, sum)
named <- sum(counts) - counts["No named candidate"]
both_ranked <- apply(orderings, 1, function(row) all(c(1L, 3L) %in% row))
both <- sum(profiles$n[both_ranked])
knitr::kable(data.frame(group = names(counts), ballots = as.integer(counts),
                        share_of_all = as.numeric(counts / sum(counts))), digits = 4)

cross <- unname(counts["Crossover ranking"])
denominator <- c("At least one named candidate" = unname(named),
                 "Both Republicans ranked" = both)
knitr::kable(data.frame(ballots = denominator, crossover = cross,
                        percent_crossover = 100 * cross / denominator), digits = 2)
