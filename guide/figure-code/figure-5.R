# Figure 5. Run from the reader project root.
library(ggplot2)
dir.create('figures', showWarnings = FALSE)
with(readRDS('figure-code/figure-5.rds'), {
  cand_colors <- c(
    "Begich, Nick"     = "red4",       # traditional Republican
    "Bye, Chris"       = "goldenrod3", # Libertarian
    "Palin, Sarah"     = "red2",       # Trump-endorsed Republican
    "Peltola, Mary S." = "royalblue4"  # Democrat
  )
  
  # A second visual encoding makes lines distinguishable in grayscale as well.
  cand_linetypes <- c(
    "Begich, Nick"     = "solid",
    "Bye, Chris"       = "dashed",
    "Palin, Sarah"     = "dotted",
    "Peltola, Mary S." = "dotdash"
  )
  
  # Shared limits retain direct comparability across panels and include Bye's
  # first-choice-only utility (-2.60).
  x_lim <- c(-3, 1.5)
  
  
  p <- ggplot(plot_df) +
    geom_vline(xintercept = 0, color = "grey80", linewidth = 0.3) +
    # Probability row: horizontal line restricted to [0, 1]
    annotate("segment", x = 0, xend = 1, y = 0, yend = 0,
             color = alpha("grey50", 0.2), linewidth = 2) +
    # Utility row: horizontal line spans the full x range
    geom_hline(yintercept = 1, color = alpha("grey50", 0.2),
               linewidth = 2) +
    geom_segment(aes(x = utility, xend = prob,
                     y = 1,       yend = 0,
                     color = candidate, linetype = candidate),
                 linewidth = 0.6,
                 arrow = grid::arrow(length = grid::unit(2.5, "mm"), type = "closed")) +
    geom_point(aes(x = utility, y = 1, color = candidate), size = 3) +
    # Candidate last names above the utility row
    geom_text(aes(x = utility, y = label_y, label = last),
              hjust = 0.5, size = 3) +
    scale_color_manual(values = cand_colors) +
    scale_linetype_manual(values = cand_linetypes) +
    scale_x_continuous(
      name   = "",
      breaks = seq(x_lim[1], x_lim[2], by = 0.5),
      limits = x_lim,
      expand = c(0, 0)
    ) +
    scale_y_continuous(
      name   = NULL,
      breaks = c(0, 1),
      labels = c("Probability", "Utility"),
      limits = c(-0.2, 1.35),
      expand = c(0, 0)
    ) +
    guides(color = "none", linetype = "none") +
    theme_minimal(base_size = 11) +
    facet_wrap(vars(panel), ncol = 1) +
    theme(
      panel.grid.major.y = element_blank(),
      panel.grid.minor   = element_blank(),
      panel.border       = element_rect(color = "grey35", fill = NA, linewidth = 0.5),
      axis.ticks.x       = element_line(),
      strip.text         = element_text(face = "bold"),
      strip.background   = element_blank(),
      plot.margin        = margin(t = 10, r = 5.5, b = 5.5, l = 5.5)
    )
  
  ggsave('figures/figure-5.pdf', p, width = 7, height = 4)
})
