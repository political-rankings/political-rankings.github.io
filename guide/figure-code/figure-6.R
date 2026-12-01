# Figure 6. Run from the reader project root.
library(ggplot2)
dir.create('figures', showWarnings = FALSE)
with(readRDS('figure-code/figure-6.rds'), {
  p_mds <- ggplot(mds_plot_df, aes(x = x, y = y)) +
    geom_hline(yintercept = 0, color = "#cccccc", linewidth = 0.4) +
    geom_vline(xintercept = 0, color = "#cccccc", linewidth = 0.4) +
    geom_segment(data = mds_line_df,
                 aes(x = x, y = y, xend = xend, yend = yend),
                 inherit.aes = FALSE, color = "#222222", linewidth = 0.6,
                 linetype = "dashed",
                 arrow = grid::arrow(ends = "both", type = "closed",
                                     length = grid::unit(0.12, "inches"))) +
    geom_point(aes(size = share, fill = first_choice, shape = first_choice),
               color = "white", stroke = 0.5, alpha = 0.85) +
    geom_label(data = mds_line_df, aes(x = label_x, y = label_y, label = label),
               inherit.aes = FALSE, size = 2.8, linewidth = 0,
               fill = scales::alpha("white", 0.85)) +
    ggrepel::geom_text_repel(data = mds_label_df, aes(x = x, y = y, label = ranking),
                              inherit.aes = FALSE, nudge_y = -0.60, size = 3,
                              colour = "#4D4D4D", fontface = "italic", seed = 20261022,
                              box.padding = 0.2, point.padding = 0.35,
                              min.segment.length = Inf, max.overlaps = Inf) +
    scale_size_area(max_size = 14, name = "Share of ballots",
                    labels = scales::percent_format(accuracy = 1),
                    breaks = c(0.01, 0.05, 0.10, 0.20)) +
    scale_fill_manual(values = cand_colors, name = "First choice", drop = FALSE) +
    scale_shape_manual(values = first_choice_shapes, name = "First choice", drop = FALSE) +
    guides(fill = guide_legend(override.aes = list(shape = unname(first_choice_shapes), size = 5,
                                                    colour = "white", alpha = 1), order = 1),
           shape = "none",
           size = "none") +
    coord_fixed(xlim = c(-3.5, 3.5), ylim = c(-3.5, 3.5)) +
    labs(x = sprintf("Dimension 1 (%.1f%% of MDS variation)", 100 * mds_axis_share[1]),
         y = sprintf("Dimension 2 (%.1f%% of MDS variation)", 100 * mds_axis_share[2])) +
    theme_bw(base_size = 12) +
    theme(legend.position = "bottom", legend.box = "vertical", panel.grid.minor = element_blank())
  ggsave('figures/figure-6.pdf', p_mds, width = 5, height = 5.5, bg = 'white')
})
