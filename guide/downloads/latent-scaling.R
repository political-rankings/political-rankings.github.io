# Run from the directory containing data/.

alaska <- readRDS("data/scaling-profiles.rds")
ranks <- alaska$ranks
codes <- apply(ranks, 1, paste0, collapse = "")
distance <- rankdist::DistanceMatrix(ranks)
dimnames(distance) <- list(codes, codes)
mds <- cmdscale(as.dist(distance), k = 2, eig = TRUE)
positive <- mds$eig[mds$eig > max(mds$eig) * 1e-10]
round(100 * positive[1:2] / sum(positive), 1)

labels <- c("1234", "1243", "1324", "1342", "1423", "1432")
ordering_codes <- vapply(strsplit(labels, ""), function(x)
  paste0(order(as.integer(x)), collapse = ""), character(1))
printed <- distance[ordering_codes, ordering_codes]
dimnames(printed) <- list(labels, labels)
knitr::kable(printed)

source("figure-code/figure-6.R", local = TRUE)

set.seed(1111)
invisible(sample.int(sum(alaska$counts), 5000))
index <- alaska$sample_profiles
unfold <- smacof::unfolding(ranks[index, , drop = FALSE], ndim = 2, type = "ordinal")
round(unfold$conf.col, 3)

source("figure-code/figure-7.R", local = TRUE)
