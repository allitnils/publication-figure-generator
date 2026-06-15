#!/usr/bin/env Rscript
# full_model_example.R — demonstrates the complete figure pipeline using synthetic data.
# Produces: output/sem_diagram.pdf, output/cfa_loadings.pdf, output/correlation_matrix.pdf

suppressPackageStartupMessages({
  library(lavaan)
  library(ggplot2)
})

source("R/themes/theme_publication.R")
source("R/functions/sem_diagram.R")
source("R/functions/cfa_loadings.R")
source("R/functions/correlation_matrix.R")

set.seed(2025)
n <- 500

# Synthetic data mirroring a 3-factor model (Liminal Spaces, Technostress, WLB)
ls1  <- rnorm(n); ls2  <- ls1 * 0.82 + rnorm(n, sd = 0.4)
ls3  <- ls1 * 0.78 + rnorm(n, sd = 0.4)
ts1  <- -ls1 * 0.65 + rnorm(n, sd = 0.5)
ts2  <- ts1  * 0.80 + rnorm(n, sd = 0.4)
ts3  <- ts1  * 0.75 + rnorm(n, sd = 0.4)
wlb1 <- ls1  * 0.85 - ts1 * 0.40 + rnorm(n, sd = 0.3)
wlb2 <- wlb1 * 0.82 + rnorm(n, sd = 0.4)
wlb3 <- wlb1 * 0.79 + rnorm(n, sd = 0.4)
rw   <- rnorm(n)
cr   <- wlb1 * 0.62 + rw * -0.35 + rnorm(n, sd = 0.5)

dat <- data.frame(ls1, ls2, ls3, ts1, ts2, ts3, wlb1, wlb2, wlb3, rw, cr)

# --- CFA ---
cfa_model <- "
  LS  =~ ls1  + ls2  + ls3
  TS  =~ ts1  + ts2  + ts3
  WLB =~ wlb1 + wlb2 + wlb3
"
cfa_fit <- cfa(cfa_model, data = dat, estimator = "MLR")
plot_cfa_loadings(
  cfa_fit,
  factor_names  = c(LS = "Liminal Spaces", TS = "Technostress", WLB = "Work-Life Balance"),
  output_path   = "output/cfa_loadings.pdf"
)

# --- SEM ---
sem_model <- "
  LS  =~ ls1  + ls2  + ls3
  TS  =~ ts1  + ts2  + ts3
  WLB =~ wlb1 + wlb2 + wlb3
  TS  ~ rw + LS
  WLB ~ LS
  cr  ~ WLB + rw
"
sem_fit <- sem(sem_model, data = dat, estimator = "MLR")
plot_sem_diagram(sem_fit, output_path = "output/sem_diagram.pdf",
                 title = "Structural Model (standardised coefficients)")

# --- Correlation matrix (manifest variables) ---
plot_correlation_matrix(dat[, c("rw", "ls1", "ts1", "wlb1", "cr")],
                        output_path = "output/correlation_matrix.pdf")

message("\nAll figures written to output/")
