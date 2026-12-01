# Figure 8. Run from the reader project root.
library(ggplot2)
dir.create('figures', showWarnings = FALSE)
with(readRDS('figure-code/figure-8.rds'), {
  p <- ggplot(plot_long, aes(x = mean, y = y_plot, color = candidate, shape = contrast)) +
    geom_hline(yintercept = seq(1.5, 3.5, by = 1), color = "grey92", linewidth = 0.5) +
    geom_vline(xintercept = 0, color = "grey50", linewidth = 0.55) +
    geom_errorbar(aes(xmin = lwr, xmax = upr),
                  width = 0, linewidth = 1.1, alpha = 0.45, orientation = "y") +
    geom_point(size = 4) +
    scale_color_manual(values = cand_colors) +
    scale_shape_manual(
      values = c(16, 17),
      labels = c("Democratic", "Republican"),
      name = NULL
    ) +
    scale_y_continuous(
      breaks = seq_along(levels(plot_long$candidate)),
      labels = levels(plot_long$candidate),
      limits = c(0.5, length(levels(plot_long$candidate)) + 0.5)
    ) +
    facet_wrap(vars(model), ncol = 1) +
    labs(
      title = "Voter party identification and first-choice probability",
      subtitle = sprintf(
        "Predicted probability difference. Fixed profile: White, no college degree; age = %.1f years.\nGender = %s; only party identification varies.",
        fix_age, fix_gender_label
      ),
      x = "First difference with independents", y = NULL
    ) +
    guides(color = "none", shape = guide_legend(title = NULL)) +
    theme_minimal(base_size = 12) +
    theme(
      panel.background   = element_rect(fill = "white", colour = NA),
      panel.grid.major.x = element_line(colour = "grey88", linewidth = 0.35),
      panel.grid.major.y = element_blank(),
      panel.grid.minor   = element_blank(),
      panel.border       = element_rect(colour = "grey75", fill = NA, linewidth = 0.35),
      strip.background   = element_rect(fill = "grey92", colour = "grey75", linewidth = 0.35),
      strip.text         = element_text(face = "bold", size = 13),
      plot.title         = element_text(face = "bold", size = 16),
      plot.subtitle      = element_text(colour = "grey30", margin = margin(b = 10)),
      legend.position    = "right",
      legend.title       = element_text(face = "bold"),
      panel.spacing      = grid::unit(1, "lines")
    )
  
  ggsave('figures/figure-8.pdf', p, width = 8, height = 8)
})
