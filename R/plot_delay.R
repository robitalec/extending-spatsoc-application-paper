plot_delay <- function(edges, leaders, DT) {
  sel_dyad <- 'E-H'

  top <- leaders[
    dyadID == 'E-H',
    .(
      ID1,
      ID2,
      direction_delay,
      direction_cor = round(direction_cor, digits = 4),
      max_direction_cor
    )
  ]

  bottom <- edges[fusionID == 591][
    timegroup < median(timegroup),
    .(
      timegroup = timegroup - min(timegroup) + 1,
      ID1,
      ID2,
      direction_cor = round(direction_cor, digits = 4),
      direction_delay
    )
  ]

  g_top <- ggplot() +
    annotation_custom(
      tableGrob(
        top,
        theme = ttheme_default(base_size = font_size),
        rows = NULL
      )
    )
  g_bottom <- ggplot() +
    annotation_custom(
      tableGrob(
        bottom,
        theme = ttheme_default(base_size = font_size),
        rows = NULL
      )
    )

  g_out <- (g_top /
    g_bottom &
    theme_void(base_size = font_size) +
      theme(plot.background = element_rect(fill = 'white', color = 'white'))) +
    plot_annotation(tag_levels = tag_levels, tag_suffix = tag_suffix) #+

  ggsave(
    file.path('graphics', 'fig_delay.png'),
    g_out,
    width = 8,
    height = 6.5
  )
}
