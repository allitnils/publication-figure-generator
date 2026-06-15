#' Plot a lower-triangle correlation matrix heatmap with significance masking.
#'
#' Non-significant correlations (p >= 0.05) are shown in grey. Significant ones
#' are coloured by direction and magnitude. Values annotated in cells.
#'
#' @param data         data.frame of numeric variables
#' @param output_path  Output file path
#' @param width        Width in mm
#' @param height       Height in mm

library(ggplot2)
library(ggcorrplot)
library(dplyr)

source(file.path(dirname(sys.frame(1)$ofile), "../themes/theme_publication.R"))

plot_correlation_matrix <- function(
    data,
    output_path = "output/correlation_matrix.pdf",
    width  = 160,
    height = 150
) {
  corr <- cor(data, use = "pairwise.complete.obs")
  pmat <- cor_pmat(data)

  p <- ggcorrplot(
    corr,
    p.mat        = pmat,
    insig        = "blank",
    method       = "square",
    type         = "lower",
    lab          = TRUE,
    lab_size     = 2.8,
    outline.col  = "white",
    ggtheme      = theme_publication(),
    colors       = c("#E74C3C", "white", "#3498DB"),
    tl.cex       = 9,
    tl.srt       = 45
  ) +
    labs(title = NULL,
         caption = "Only significant correlations shown (p < .05). Pairwise N.") +
    theme(
      axis.text.x = element_text(hjust = 1),
      legend.title = element_text(size = 8),
      legend.text  = element_text(size = 8)
    )

  save_publication_figure(p, tools::file_path_sans_ext(output_path), width = width, height = height)
  invisible(p)
}
