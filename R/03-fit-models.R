# 03-fit-models.R ------------------------------------------------------------
# Model fitting and inference helpers for the CalEnviroScreen analysis. The
# report sources this file, so the functions return objects rather than
# printing them.

suppressPackageStartupMessages({
  library(dplyr)
  library(sandwich)
})

#' Fit the three candidate models compared in the report
#'
#' All three use the log of the asthma rate as the response.
#' - proposal:    PM2.5 and poverty, both untransformed (the proposed model)
#' - final:       PM2.5 and log(poverty)
#' - interaction: the final model plus a PM2.5 x log(poverty) interaction
fit_candidate_models <- function(data) {
  list(
    proposal = lm(log(asthma) ~ pm25 + poverty, data = data),
    final = lm(log(asthma) ~ pm25 + log(poverty), data = data),
    interaction = lm(log(asthma) ~ pm25 * log(poverty), data = data)
  )
}

#' Coefficient table with usual and county-clustered standard errors
#'
#' Clustered standard errors allow the errors of tracts in the same county to
#' be correlated and to have unequal variances (Zeileis et al. 2020).
coef_table <- function(fit, cluster, level = 0.95) {
  usual_se <- sqrt(diag(stats::vcov(fit)))
  cluster_se <- sqrt(diag(sandwich::vcovCL(fit, cluster = cluster, type = "HC1")))
  t_crit <- stats::qt(1 - (1 - level) / 2, stats::df.residual(fit))
  estimate <- stats::coef(fit)

  data.frame(
    term = names(estimate),
    estimate = unname(estimate),
    usual_se = unname(usual_se),
    usual_p = unname(2 * stats::pt(-abs(estimate / usual_se), stats::df.residual(fit))),
    cluster_se = unname(cluster_se),
    cluster_t = unname(estimate / cluster_se),
    cluster_p = unname(2 * stats::pt(-abs(estimate / cluster_se), stats::df.residual(fit))),
    conf_low = unname(estimate - t_crit * cluster_se),
    conf_high = unname(estimate + t_crit * cluster_se)
  )
}

#' Percent change in the asthma rate implied by a log-scale coefficient
pct_change <- function(b, units = 1) 100 * (exp(b * units) - 1)

#' Mean residual within equal-sized bins of a predictor
#'
#' A flat profile near zero means the model captures the shape of the
#' relationship with that predictor.
binned_residuals <- function(fit, predictor, n_bins = 10) {
  data.frame(x = predictor, resid = stats::resid(fit)) %>%
    mutate(bin = dplyr::ntile(x, n_bins)) %>%
    group_by(bin) %>%
    summarise(mean_x = mean(x), mean_resid = mean(resid), .groups = "drop")
}

if (sys.nframe() == 0) {
  processed <- readRDS(file.path("data", "processed", "ces.rds"))
  fits <- fit_candidate_models(processed$analysis)
  print(summary(fits$final))
  print(coef_table(fits$final, cluster = ~county))
}
