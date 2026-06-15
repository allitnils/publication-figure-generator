#' Plot CFA factor loadings as a horizontal bar chart with 95% CIs.
#'
#' @param fit          lavaan cfa() fit object
#' @param factor_names Named vector mapping lavaan factor names to display labels
#' @param output_path  Output file path (.pdf or .png)
#' @param width        Width in mm (default 180)
#' @param height       Height in mm (default 140)

library(lavaan)
library(ggplot2)
library(dplyr)
library(tidyr)

source(file.path(dirname(sys.frame(1)$ofile), "../themes/theme_publication.R"))

plot_cfa_loadings <- function(
    fit,
    factor_names = NULL,
    output_path  = "output/cfa_loadings.pdf",
    width  = 180,
    height = 140
) {
  params <- parameterEstimates(fit, standardized = TRUE, ci = TRUE)
  loadings <- params[params$op == "=~", c("lhs", "rhs", "std.all", "ci.lower", "ci.upper", "pvalue")]
  names(loadings) <- c("factor", "indicator", "loading", "ci_lo", "ci_hi", "pvalue")

  # Apply display labels if provided
  if (!is.null(factor_names)) {
    loadings$factor <- factor_names[loadings$factor]
    loadings$factor[is.na(loadings$factor)] <- loadings$factor[is.na(loadings$factor)]
  }

  loadings$significant <- loadings$pvalue < 0.05
  loadings$indicator   <- factor(loadings$indicator, levels = rev(unique(loadings$indicator)))

  p <- ggplot(loadings, aes(x = loading, y = indicator, colour = factor, fill = factor)) +
    geom_vline(xintercept = 0.5, linetype = "dashed", colour = "#AAAAAA", linewidth = 0.4) +
    geom_errorbarh(aes(xmin = ci_lo, xmax = ci_hi), height = 0.3, linewidth = 0.5,
                   position = position_dodge(0.5)) +
    geom_point(size = 3, shape = 21, colour = "white", stroke = 0.3,
               position = position_dodge(0.5)) +
    geom_text(aes(label = sprintf("%.3f", loading)),
              hjust = -0.3, size = 2.8, show.legend = FALSE,
              position = position_dodge(0.5)) +
    scale_x_continuous(limits = c(0, 1.15), breaks = seq(0, 1, 0.2),
                       expand = expansion(mult = c(0.02, 0.05))) +
    scale_colour_manual(values = unname(PALETTE_PUBLICATION[c("primary", "accent", "highlight")])) +
    scale_fill_manual(values   = unname(PALETTE_PUBLICATION[c("primary", "accent", "highlight")])) +
    labs(x = "Standardised Loading (95% CI)", y = NULL,
         colour = "Factor", fill = "Factor",
         caption = "Dashed line = loading threshold of 0.50") +
    theme_publication(legend_pos = "bottom") +
    theme(legend.key.size = unit(0.4, "cm"))

  save_publication_figure(p, tools::file_path_sans_ext(output_path), width = width, height = height)
  invisible(p)
}
