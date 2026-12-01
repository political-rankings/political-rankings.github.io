# Run from the directory containing data/.

membership <- read.csv("data/isr-membership.csv", check.names = FALSE)
candidate <- names(membership)[1:4]
knitr::kable(membership, digits = c(0, 0, 0, 0, 3, 3, 3, 0))

repeated <- duplicated(membership[candidate]) |
  duplicated(membership[candidate], fromLast = TRUE)
knitr::kable(membership[repeated, c(candidate, "top_cluster")])
