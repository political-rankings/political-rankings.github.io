# Run from the directory containing data/.

profiles <- read.csv("data/alaska-survey-ranking-profiles.csv")
first_choice <- sapply(profiles[c("Peltola", "Begich", "Palin", "Bye")],
                       function(rank) sum(profiles$n[rank == 1]))
sort(round(100 * first_choice / sum(profiles$n), 1), decreasing = TRUE)
