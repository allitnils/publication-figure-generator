#' Plot a structural equation model path diagram from a lavaan fit object.
#'
#' Renders a clean path diagram with standardised β coefficients and significance
#' stars annotated on each path. Output is journal-ready (white background, black paths).
#'
#' @param fit         lavaan sem() fit object
#' @param output_path File path for output (extension determines format: .pdf, .png, .svg)
#' @param title       Optional plot title (omit for journal figures)
#' @param width       Width in mm
#' @param height      Height in mm
#' @param sig_colour  Colour for significant paths (default: near-black)
#' @param ns_colour   Colour for non-significant paths (default: grey)

library(lavaan)
library(semPlot)
library(ggplot2)
library(grDevices)

source(file.path(dirname(sys.frame(1)$ofile), "../themes/theme_publication.R"))

plot_sem_diagram <- function(
    fit,
    output_path,
    title = NULL,
    width = 240,
    height = 180,
    sig_colour = "#2C3E50",
    ns_colour = "#BDC3C7"
) {
  params <- parameterEstimates(fit, standardized = TRUE)
  paths  <- params[params$op == "~", ]

  # Determine edge colours by significance
  edge_colours <- ifelse(paths$pvalue < 0.05, sig_colour, ns_colour)

  # Build labels: β = .xxx ***
  sig_stars <- function(p) {
    if (p < 0.001) "***"
    else if (p < 0.01) "**"
    else if (p < 0.05) "*"
    else ""
  }
  edge_labels <- sprintf(
    "β = %.3f%s",
    paths$std.all,
    sapply(paths$pvalue, sig_stars)
  )

  # Render via semPlot
  ext <- tolower(tools::file_ext(output_path))
  width_in  <- width  / 25.4
  height_in <- height / 25.4

  open_device <- function() {
    switch(ext,
      pdf  = pdf(output_path,  width = width_in, height = height_in),
      png  = png(output_path,  width = width, height = height, units = "mm", res = 300),
      svg  = svg(output_path,  width = width_in, height = height_in),
      stop("Unsupported format: ", ext)
    )
  }

  open_device()
  semPaths(
    fit,
    what         = "std",
    edge.label.cex  = 0.7,
    edge.color      = edge_colours,
    node.width      = 1.4,
    node.height     = 0.8,
    mar             = c(4, 4, 4, 4),
    style           = "lisrel",
    layout          = "tree2",
    nCharNodes      = 0,
    residuals       = FALSE,
    intercepts      = FALSE,
    title           = !is.null(title),
    title.cex       = 0.9
  )
  if (!is.null(title)) title(title, cex.main = 0.9)
  dev.off()

  message("SEM diagram saved: ", output_path)
  invisible(paths)
}
