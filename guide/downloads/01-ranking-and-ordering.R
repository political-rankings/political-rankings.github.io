# Run from the directory containing data/.

profiles <- read.csv('data/alaska-survey-ranking-profiles.csv')
candidates <- c('Peltola', 'Begich', 'Palin', 'Bye')
head(profiles)

orderings <- t(apply(profiles[candidates], 1L, \(x) candidates[order(x)]))
colnames(orderings) <- paste0('choice_', seq_along(candidates))
head(data.frame(orderings, n = profiles$n))

profiles$prop <- profiles$n / sum(profiles$n)
head(profiles[order(-profiles$prop), ], 10L)

long <- stack(profiles[candidates])
names(long) <- c("rank", "candidate")
long$profile <- rep(seq_len(nrow(profiles)), times = length(candidates))
long$n <- profiles$n[long$profile]
long[long$profile == 1, c("profile", "candidate", "rank", "n")]
first <- subset(long, rank == 1)
aggregate(n ~ candidate, data = first, FUN = sum)
