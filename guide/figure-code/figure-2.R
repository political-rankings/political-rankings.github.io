# Figure 2. Run from the reader project root.
library(ggplot2)
dir.create('figures', showWarnings = FALSE)
with(readRDS('figure-code/figure-2.rds'), {
  figure_2 <- ggplot2::ggplot(profile_data) +
    ggplot2::geom_rect(
      data = bye_band,
      ggplot2::aes(xmin = xmin, xmax = xmax, ymin = ymin, ymax = ymax),
      inherit.aes = FALSE,
      fill = 'grey85',
      colour = NA,
      alpha = 0.5
    ) +
    ggplot2::geom_col(
      ggplot2::aes(x = proportion, y = ranking_profile, fill = first_choice),
      width = 0.84
    ) +
    ggplot2::facet_wrap(~estimator, nrow = 1L) +
    ggplot2::scale_fill_manual(values = candidate_colors, guide = 'none') +
    ggplot2::scale_x_continuous(
      name = 'Proportion of Ranking Profiles',
      labels = scales::label_percent(accuracy = 1L)
    ) +
    ggplot2::scale_y_discrete(name = NULL) +
    ggplot2::theme_bw() +
    ggplot2::theme(
      panel.grid.minor = ggplot2::element_blank(),
      panel.grid.major.y = ggplot2::element_blank(),
      strip.background = ggplot2::element_rect(fill = 'grey85'),
      strip.text = ggplot2::element_text(face = 'plain'),
      legend.position = 'none'
    )
  
  ggsave('figures/figure-2.pdf', figure_2, width = 8, height = 4)
})
