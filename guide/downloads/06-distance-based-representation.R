# Run from the directory containing data/.

profiles <- read.csv('data/alaska-survey-ranking-profiles.csv')
candidates <- c('Peltola', 'Begich', 'Palin', 'Bye')
ranks <- as.matrix(profiles[candidates])
weights <- profiles$n / sum(profiles$n)

d_squared <- as.matrix(dist(ranks, method = 'euclidean'))^2
d_footrule <- as.matrix(dist(ranks, method = 'manhattan'))
max(d_squared)
max(d_footrule)

pair_weights <- outer(weights, weights)
c(squared_spearman = sum(pair_weights * d_squared),
  footrule = sum(pair_weights * d_footrule))

moments <- read.csv("data/survey-party-rank-moments.csv")
dem <- subset(moments, party == "Democrat")
rep_group <- subset(moments, party == "Republican")
p <- dem$n[1] / (dem$n[1] + rep_group$n[1])
within <- 2 * sum(p * dem$variance_rank + (1 - p) * rep_group$variance_rank)
between <- 2 * p * (1 - p) * sum((dem$mean_rank - rep_group$mean_rank)^2)
total <- within + between
round(c(total = total, within = within, between = between,
        percent_between = 100 * between / total), 4)
