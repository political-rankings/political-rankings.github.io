# Run from the directory containing data/.

models <- readRDS("data/prediction-models.rds")
term <- "cand_pRepublican:voter_partyRepublican"
round(c(estimate = unname(models$ranking$beta[term]),
        SE = sqrt(models$ranking$covariance[term, term])), 3)

simulate_contrasts <- function(model, seed) {
  set.seed(seed)
  beta <- MASS::mvrnorm(5000, mu = model$beta, Sigma = model$covariance)
  probabilities <- lapply(model$X, function(x) {
    utility <- beta %*% t(x)
    weight <- exp(utility - apply(utility, 1, max))
    weight / rowSums(weight)
  })
  do.call(rbind, lapply(2:3, function(i) {
    delta <- probabilities[[i]] - probabilities[[1]]
    data.frame(party = models$parties[i], candidate = models$candidates,
               mean = colMeans(delta), lower = apply(delta, 2, quantile, .025),
               upper = apply(delta, 2, quantile, .975), row.names = NULL)
  }))
}
ranking <- simulate_contrasts(models$ranking, 2022)
first <- simulate_contrasts(models$first, 2023)
results <- rbind(data.frame(model = "Full ranking", ranking),
                 data.frame(model = "First choice", first))

display <- results
display[c("mean", "lower", "upper")] <- 100 * display[c("mean", "lower", "upper")]
knitr::kable(display, digits = 1)

source("figure-code/figure-8.R", local = TRUE)
