# Synthetic check for the confidence-band utility.
#
# Run from the repository root:
#   source("scripts/run_confidence_band_check.R")

source(file.path("src", "confidence_band.R"))

sample_df <- utils::read.csv(file.path("data", "sample", "synthetic_validation_pairs.csv"))

result <- ci_band_depth_linear(
  x_truth = sample_df$truth_depth_m,
  y_est = sample_df$estimated_depth_m,
  by = 0.5
)

print(result$summary)
