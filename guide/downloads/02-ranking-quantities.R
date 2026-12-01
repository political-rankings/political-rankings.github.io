# Run from the directory containing data/.

profiles <- read.csv("data/alaska-survey-ranking-profiles.csv")
candidates <- c("Begich", "Bye", "Palin", "Peltola")
responses <- profiles[rep(seq_len(nrow(profiles)), profiles$n), candidates]
names(responses) <- paste0("ch_", 1:4)
responses$id <- seq_len(nrow(responses))
responses$anc <- 1L

fit <- rankingQ::imprr_direct(data = responses, J = 4, main_q = "ch",
                              anc_correct = "anc", n_bootstrap = 200,
                              seed = 20260827, verbose = FALSE)
estimates <- fit$results
for (i in seq_along(candidates)) {
  item <- paste0("ch_", i)
  estimates$item[estimates$item == item] <- candidates[i]
  estimates$outcome <- gsub(item, candidates[i], estimates$outcome, fixed = TRUE)
}
knitr::kable(estimates[c("qoi", "item", "outcome", "mean", "lower", "upper")], digits = 3)

source("figure-code/figure-4.R", local = TRUE)
