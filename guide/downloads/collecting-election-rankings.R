# Run from the directory containing data/.

profiles <- read.csv('data/alaska-cvr-ordering-profiles.csv')
head(profiles)
sum(profiles$n)

positions <- as.matrix(profiles[paste0('rank', seq_len(4L))])
n_ranked <- apply(positions, 1L, \(x) length(unique(x[x > 0L])))
ballot_counts <- aggregate(list(n = profiles$n), list(n_ranked = n_ranked), sum)
ballot_counts$share <- ballot_counts$n / sum(ballot_counts$n)
ballot_counts
