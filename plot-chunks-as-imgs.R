library(ggplot2)
library(quarto)
library(data.table)

inspected <- quarto_inspect('index.qmd')
code <- inspected$fileInformation$index.qmd$codeCells
DT <- as.data.table(code)[!(metadata.eval)]

DT[, n_lines := stringr::str_count(source, '\n')]
DT[,
  longest_line := max(sapply(
    stringr::str_split(source, '\n'),
    stringr::str_length
  )),
  by = source
]

DT[, width := longest_line * 0.25]
DT[, height := n_lines * 0.6]

DT[,
  {
    g <- ggplot() +
      annotate(
        geom = 'text',
        x = 0,
        y = n_lines,
        size = 10,
        hjust = 0,
        family = 'mono',
        label = source
      ) +
      xlim(0, 20) +
      theme_void() +
      theme(margins = margin())
    ggsave(
      g,
      filename = file.path(
        'graphics',
        'code-chunks',
        paste0(metadata.label, '.png')
      ),
      height = height,
      width = width
    )
    metadata.label
  },
  by = .I
]
