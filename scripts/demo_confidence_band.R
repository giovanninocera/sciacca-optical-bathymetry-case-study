# Synthetic demonstration for the confidence-band utility.
#
# Run from the repository root:
#   source("scripts/demo_confidence_band.R")

source(file.path("src", "confidence_band.R"))

demo_df <- utils::read.csv(file.path("data", "demo", "synthetic_validation_pairs.csv"))

result <- ci_band_depth_linear(
  x_truth = demo_df$truth_depth_m,
  y_est = demo_df$estimated_depth_m,
  by = 0.5
)

print(result$summary)
