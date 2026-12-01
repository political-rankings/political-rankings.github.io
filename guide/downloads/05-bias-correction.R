# Run from the directory containing data/.

profiles <- read.csv('data/alaska-survey-ranking-profiles.csv')
candidates <- c('Begich', 'Bye', 'Palin', 'Peltola')
ranks <- profiles[rep(seq_len(nrow(profiles)), profiles$n), candidates]
p_random <- 0.3
fit <- rankingQ::imprr_weights(data = ranks, J = length(candidates),
                     main_q = candidates, p_random = p_random)
estimates <- fit$rankings
head(estimates)

label <- function(x) {
  r <- as.integer(strsplit(x, '', fixed = TRUE)[[1L]])
  paste(candidates[order(r)], collapse = ' > ')
}
estimates$profile <- vapply(estimates$ranking, label, character(1L))
estimates[order(-estimates$prop_obs), c('profile', 'prop_obs', 'prop_bc')]

source("figure-code/figure-2.R", local = TRUE)
