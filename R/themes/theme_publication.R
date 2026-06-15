#' Publication-ready ggplot2 theme targeting APA 7 / journal submission standards.
#'
#' Usage:
#'   library(ggplot2)
#'   source("R/themes/theme_publication.R")
#'   ggplot(data, aes(x, y)) + geom_point() + theme_publication()

library(ggplot2)

# Colour palette — APA/journal safe (print and colour-blind accessible)
PALETTE_PUBLICATION <- c(
  primary   = "#2C3E50",  # near-black
  secondary = "#7F8C8D",  # grey
  accent    = "#E74C3C",  # red — significant paths
  neutral   = "#BDC3C7",  # light grey — non-significant
  highlight = "#3498DB"   # blue — indirect effects
)

theme_publication <- function(base_size = 11, base_family = "serif", legend_pos = "bottom") {
  theme_bw(base_size = base_size, base_family = base_family) %+replace%
    theme(
      # Panel
      panel.border       = element_rect(colour = "black", fill = NA, linewidth = 0.5),
      panel.grid.major   = element_line(colour = "#EEEEEE", linewidth = 0.3),
      panel.grid.minor   = element_blank(),
      panel.background   = element_rect(fill = "white"),

      # Axes
      axis.line          = element_blank(),
      axis.ticks         = element_line(colour = "black", linewidth = 0.3),
      axis.text          = element_text(size = base_size * 0.85),
      axis.title         = element_text(size = base_size, face = "bold"),
      axis.title.x       = element_text(margin = margin(t = 8)),
      axis.title.y       = element_text(margin = margin(r = 8), angle = 90),

      # Legend
      legend.position    = legend_pos,
      legend.background  = element_blank(),
      legend.key         = element_blank(),
      legend.title       = element_text(size = base_size * 0.9, face = "bold"),
      legend.text        = element_text(size = base_size * 0.85),

      # Facets
      strip.background   = element_rect(fill = "#F5F5F5", colour = "black", linewidth = 0.5),
      strip.text         = element_text(size = base_size * 0.9, face = "bold"),

      # Plot labels
      plot.title         = element_text(size = base_size * 1.2, face = "bold",
                                        hjust = 0, margin = margin(b = 6)),
      plot.subtitle      = element_text(size = base_size * 0.95, hjust = 0,
                                        colour = "#555555", margin = margin(b = 10)),
      plot.caption       = element_text(size = base_size * 0.75, hjust = 1,
                                        colour = "#777777", margin = margin(t = 8)),
      plot.margin        = margin(12, 12, 8, 8)
    )
}

#' Save a figure in multiple publication formats.
#'
#' @param plot  ggplot object
#' @param path  Output path without extension (e.g. "output/figure_1")
#' @param width Width in mm (default 180 — double-column)
#' @param height Height in mm (default 120)
#' @param dpi   Resolution for raster output (default 300)
save_publication_figure <- function(plot, path, width = 180, height = 120, dpi = 300) {
  dir.create(dirname(path), recursive = TRUE, showWarnings = FALSE)

  # PDF (vector — preferred for journal submission)
  ggsave(paste0(path, ".pdf"), plot = plot,
         width = width, height = height, units = "mm", device = "pdf")

  # PNG (300 DPI — for review manuscripts and supplementary)
  ggsave(paste0(path, ".png"), plot = plot,
         width = width, height = height, units = "mm", dpi = dpi, device = "png")

  message("Saved: ", path, ".pdf + .png")
  invisible(plot)
}
