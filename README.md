# Publication-Quality Figure Generator

R toolkit for generating publication-ready figures for structural equation modelling (SEM), confirmatory factor analysis (CFA), correlation matrices, and path diagrams. Targets journal submission standards (APA 7, 300 DPI, vector-ready PDF/SVG).

## Features

- **SEM path diagrams** — auto-layout from lavaan model syntax, annotated with β coefficients and significance stars
- **CFA loading plots** — factor loading bar charts with confidence intervals
- **Correlation matrices** — lower-triangle heatmaps with significance masking
- **Mediation diagrams** — indirect effect visualisation with bootstrapped CIs
- **Moderation plots** — Johnson-Neyman region visualisation
- **Consistent theme** — single `theme_publication()` applies journal-ready typography and spacing across all output types
- **Multi-format export** — PDF (vector), PNG (300 DPI), SVG — one call

## Quick Start

```r
source("R/functions/sem_diagram.R")
source("R/functions/cfa_loadings.R")
source("R/themes/theme_publication.R")

# SEM diagram from lavaan fit object
plot_sem_diagram(fit, output_path = "output/model.pdf")

# CFA loadings
plot_cfa_loadings(fit, factor_names = c("Liminal Spaces", "Technostress", "WLB"),
                  output_path = "output/cfa_loadings.pdf")
```

## Example: Full Model Figure

```r
source("examples/full_model_example.R")
# Renders output/full_model_sem.pdf and output/full_model_sem.png
```

## Repository Layout

```
R/
  functions/     Core plotting functions
  themes/        ggplot2 theme and colour palettes
examples/        Reproducible example scripts
output/          Generated figures (git-ignored)
templates/       TikZ LaTeX templates for journal submission
```

## Requirements

- R ≥ 4.3
- lavaan, semPlot, ggplot2, corrplot, ggcorrplot, patchwork, tidyverse
- Install: `Rscript -e "install.packages(c('lavaan','semPlot','ggplot2','corrplot','ggcorrplot','patchwork','tidyverse'))"`

## Output Standards

All figures default to:
- 180mm width (single column: 88mm, double column: 180mm) — configurable
- 300 DPI PNG + vector PDF
- APA 7 colour palette (black, white, grey-50)
- Font: Times New Roman (serif) or Helvetica (sans-serif) — configurable

## License

MIT
