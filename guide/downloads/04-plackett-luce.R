# Run from the directory containing data/.

library(PlackettLuce)
profiles <- read.csv('data/alaska-cvr-rank-profiles.csv', check.names = FALSE)
candidates <- c('Begich, Nick', 'Bye, Chris', 'Palin, Sarah', 'Peltola, Mary S.')
rankings <- as.rankings(as.matrix(profiles[candidates]), input = 'rankings')
fit <- PlackettLuce(rankings, weights = profiles$n)
worth <- coef(fit, log = FALSE)
worth

utility <- coef(fit, ref = 'Begich, Nick', log = TRUE)
probability <- exp(utility) / sum(exp(utility))
data.frame(candidate = names(utility), utility, probability, row.names = NULL)

source("figure-code/figure-5.R", local = TRUE)
