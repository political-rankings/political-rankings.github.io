# Figure 7. Run from the reader project root.
library(ggplot2)
dir.create('figures', showWarnings = FALSE)
with(readRDS('figure-code/figure-7.rds'), {
  p_unfolding <- ggplot(unfolding_plot_df, aes(x = x, y = y)) +
    geom_hline(yintercept = 0, color = "#cccccc", linewidth = 0.4) +
    geom_vline(xintercept = 0, color = "#cccccc", linewidth = 0.4) +
    geom_point(aes(size = share, fill = first_choice, shape = first_choice),
               color = "white", stroke = 0.5, alpha = 0.85) +
    ggrepel::geom_text_repel(data = unfolding_label_df, aes(x = x, y = y, label = ranking),
                              inherit.aes = FALSE, nudge_y = -0.25, size = 3,
                              colour = "#4D4D4D", fontface = "italic", seed = 20261022,
                              box.padding = 0.2, point.padding = 0.35,
                              min.segment.length = Inf, max.overlaps = Inf) +
    geom_point(data = unfolding_candidate_df, aes(x = x, y = y, fill = candidate),
               inherit.aes = FALSE, color = "black", stroke = 0.8, size = 4,
               show.legend = FALSE) +
    ggrepel::geom_text_repel(data = unfolding_candidate_df,
                              aes(x = x, y = y, label = candidate),
                              inherit.aes = FALSE, nudge_y = -0.25, size = 3,
                              fontface = "bold", colour = "black", seed = 20261022,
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
    labs(x = "Dimension 1", y = "Dimension 2") +
    theme_bw(base_size = 12) +
    theme(legend.position = "bottom", legend.box = "vertical", panel.grid.minor = element_blank())
  ggsave('figures/figure-7.pdf', p_unfolding, width = 5, height = 5.5, bg = 'white')
})
