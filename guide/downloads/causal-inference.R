# Run from the directory containing data/.

inputs <- readRDS("data/endorsement-summaries.rds")
endorsement_effects <- function(s) {
  rate <- s$wins / s$n
  # Each row subtracts the first level from the corresponding level mean.
  contrast <- diag(length(rate))
  contrast[, 1] <- contrast[, 1] - 1
  covariance <- s$score_products / outer(s$n, s$n) *
    s$respondents / (s$respondents - 1)
  se <- sqrt(diag(contrast %*% covariance %*% t(contrast)))
  estimate <- drop(contrast %*% rate)
  se[1] <- NA_real_
  data.frame(level = s$level, estimate = estimate,
             lower = estimate - qnorm(.975) * se,
             upper = estimate + qnorm(.975) * se)
}
effects <- do.call(rbind, lapply(names(inputs), function(design)
  data.frame(design = design, endorsement_effects(inputs[[design]]))))
knitr::kable(effects, digits = 3, row.names = FALSE)

widths <- transform(effects, width_pp = 100 * (upper - lower))
widths <- subset(widths, !is.na(width_pp))
knitr::kable(xtabs(width_pp ~ level + design, widths), digits = 1)

source("figure-code/figure-9.R", local = TRUE)
