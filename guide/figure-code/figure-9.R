# Figure 9. Run from the reader project root.
library(ggplot2)
dir.create('figures', showWarnings = FALSE)
with(readRDS('figure-code/figure-9.rds'), {
  gg_panels <- ggplot(comparison_df, aes(x = estimate, y = y_pos, colour = result, shape = result)) +
    geom_vline(xintercept = 0, colour = "gray") +
    # dashed divider between features (none drawn when the model has one feature)
    { if (length(divider_y) > 0)
      geom_hline(yintercept = divider_y, colour = "grey", linewidth = 0.5) } +
    # baselines have no CI (lower/upper are NA), so only their point is drawn
    geom_errorbarh(aes(xmin = lower, xmax = upper), height = 0, linewidth = 0.45, na.rm = TRUE) +
    geom_point(size = 3.5) +
    scale_colour_manual(values = c("Ranking conjoint (2 tasks)" = "purple",
                                   "Binary conjoint (2 tasks)" = "orange",
                                   "Binary conjoint (5 tasks)" = "darkorange3"),
                        name = NULL) +
    scale_shape_manual(values = c("Ranking conjoint (2 tasks)" = 16,
                                  "Binary conjoint (2 tasks)" = 17,
                                  "Binary conjoint (5 tasks)" = 17),
                       name = NULL) +
    guides(colour = guide_legend(nrow = 2, byrow = TRUE),
           shape = guide_legend(nrow = 2, byrow = TRUE)) +
    # explicit limits preserve the feature layout on the axis
    scale_y_continuous(breaks = y_layout$y, labels = y_layout$display_label,
                       limits = c(0.5, max(y_layout$y) + 0.5), expand = expansion()) +
    scale_x_continuous(limits = c(-x_lim, x_lim), breaks = seq(-0.2, 0.2, 0.1)) +
    labs(x = "Estimated AMCE", y = NULL) +
    theme_bw(base_size = 12) +
    theme(legend.position  = "bottom",
          panel.grid       = element_blank(),
          strip.background = element_rect(fill = "grey95"),
          strip.text       = element_text(size = 17, lineheight = 1.05),
          axis.text        = element_text(size = 16),
          axis.title.x     = element_text(size = 20),
          legend.text      = element_text(size = 13),
          legend.title     = element_text(size = 14),
          legend.key.width = grid::unit(1.1, "cm"),
          legend.key.height = grid::unit(0.6, "cm"))
  
  ggsave('figures/figure-9.pdf', gg_panels, width = 22, height = 10 + 0.8 * nrow(y_layout), units = 'cm', device = grDevices::cairo_pdf)
})
