# Base-R checks for the confidence-band utility.

assert_true <- function(condition, message) {
  if (!isTRUE(condition)) {
    stop(message, call. = FALSE)
  }
}

source(file.path("src", "confidence_band.R"))

sample_df <- utils::read.csv(file.path("data", "sample", "synthetic_validation_pairs.csv"))

result <- ci_band_depth_linear(
  x_truth = sample_df$truth_depth_m,
  y_est = sample_df$estimated_depth_m,
  by = 0.5
)

assert_true(is.list(result), "ci_band_depth_linear() should return a list.")
assert_true(all(c("bin_stats", "used_for_regression", "band_curve", "summary") %in% names(result)), "Result is missing expected sections.")
assert_true(nrow(result$band_curve) == 200, "Default band curve should contain 200 rows.")
assert_true(nrow(result$used_for_regression) >= 2, "Regression should use at least two populated bins.")
assert_true(is.finite(result$summary$acc_r2), "Accuracy R2 should be finite.")
assert_true(result$summary$acc_r2 > 0.85, "Synthetic validation fixture should retain a strong linear relationship.")
assert_true(is.finite(result$summary$acc_rmse), "RMSE should be finite.")
assert_true(result$summary$acc_rmse > 0, "RMSE should be positive for the noisy synthetic fixture.")
assert_true(result$summary$mean_half_width_abs > 0, "Confidence half-width should be positive.")
