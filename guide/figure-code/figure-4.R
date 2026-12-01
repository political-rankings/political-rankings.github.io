# Figure 4. Run from the reader project root.
library(ggplot2)
library(dplyr)
dir.create('figures', showWarnings = FALSE)
with(readRDS('figure-code/figure-4.rds'), {
  plot_theme <- theme_bw(base_size = 8) +
    theme(
      panel.grid.minor = element_blank(),
      panel.grid.major.y = element_blank(),
      strip.background = element_rect(fill = "grey92", colour = NA),
      strip.text = element_text(face = "bold", size = 8),
      plot.title = element_text(face = "bold", hjust = 0.5),
      axis.text = element_text(size = 7)
    )
  
  # Visualize each family of direct estimates using the same structure as the
  # rankingQ example: facets identify the candidate or pairwise comparison.
  p1 <- df |>
    filter(qoi == "average rank") |>
    ggplot(aes(x = mean, y = item, colour = item)) +
    geom_point(size = 2) +
    geom_errorbar(aes(xmin = lower, xmax = upper), width = 0, orientation = "y") +
    scale_colour_manual(values = candidate_colors, guide = "none") +
    xlab("") + ylab("") + plot_theme + ggtitle("Average rank")
  
  p2 <- df |>
    filter(qoi == "marginal ranking") |>
    ggplot(aes(x = mean, y = outcome, colour = item)) +
    geom_point(size = 2) +
    geom_errorbar(aes(xmin = lower, xmax = upper), width = 0, orientation = "y") +
    geom_text(
      data = \(data) filter(data, multinomial_available),
      aes(label = "**"), vjust = 1.7, fontface = "bold", colour = "black", size = 3, show.legend = FALSE
    ) +
    scale_colour_manual(values = candidate_colors, guide = "none") +
    facet_wrap(~item) +
    xlab("") + ylab("") + plot_theme + ggtitle("Marginal ranking")
  
  p3 <- df |>
    filter(qoi == "top-k ranking") |>
    ggplot(aes(x = mean, y = outcome, colour = item)) +
    geom_point(size = 2) +
    geom_errorbar(aes(xmin = lower, xmax = upper), width = 0, orientation = "y") +
    geom_text(
      data = \(data) filter(data, multinomial_available),
      aes(label = "**"), vjust = 1.7, fontface = "bold", colour = "black", size = 3, show.legend = FALSE
    ) +
    scale_colour_manual(values = candidate_colors, guide = "none") +
    facet_wrap(~item) +
    xlab("") + ylab("") + plot_theme + ggtitle("Top-k ranking")
  
  p4 <- df |>
    filter(qoi == "pairwise ranking") |>
    ggplot(aes(x = mean, y = item, colour = item)) +
    geom_point(size = 2) +
    geom_errorbar(aes(xmin = lower, xmax = upper), width = 0, orientation = "y") +
    scale_colour_manual(values = candidate_colors, guide = "none") +
    facet_wrap(~outcome) +
    xlab("") + ylab("") + plot_theme + ggtitle("Pairwise ranking")
  
  figure_4 <- ggpubr::annotate_figure(
    ggpubr::ggarrange(p1, p2, p3, p4, ncol = 2, nrow = 2),
    bottom = ggpubr::text_grob(
      "** Available from first-choice-only multinomial data. All unmarked quantities require complete rankings.",
      size = 8
    )
  )
  
  ggsave('figures/figure-4.pdf', figure_4, width = 8, height = 5.5)
})
