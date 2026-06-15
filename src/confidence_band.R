# Confidence-band utilities for optical-vs-reference bathymetry validation.
#
# This file extracts and cleans the most reusable part of the archived
# validation workflow: depth-dependent residual envelopes and summary metrics.

ci_band_depth_linear <- function(
  x_truth,
  y_est,
  by = 0.5,
  probs = c(0.05, 0.95),
  grid_n = 200,
  min_n_reg = 10
) {
  stopifnot(length(x_truth) == length(y_est))

  ok <- is.finite(x_truth) & is.finite(y_est)
  x <- as.numeric(x_truth[ok])
  y <- as.numeric(y_est[ok])
  residuals <- y - x

  x_range <- range(x, na.rm = TRUE)
  breaks <- seq(floor(x_range[1]), ceiling(x_range[2]), by = by)
  if (length(breaks) < 3) {
    breaks <- pretty(x, n = 5)
  }

  bin_id <- cut(x, breaks = breaks, include.lowest = TRUE, right = FALSE)
  mids <- 0.5 * (head(breaks, -1) + tail(breaks, -1))

  q_low <- q_high <- rep(NA_real_, length(mids))
  n_bin <- integer(length(mids))

  for (i in seq_along(mids)) {
    indices <- which(bin_id == levels(bin_id)[i])
    n_bin[i] <- length(indices)
    if (n_bin[i] > 0) {
      qs <- stats::quantile(residuals[indices], probs = probs, na.rm = TRUE, type = 7)
      q_low[i] <- qs[1]
      q_high[i] <- qs[2]
    }
  }

  bin_stats <- data.frame(
    depth = mids,
    q_low = q_low,
    q_high = q_high,
    n = n_bin
  )

  reg_df <- subset(
    bin_stats,
    n >= min_n_reg & is.finite(q_low) & is.finite(q_high)
  )

  if (nrow(reg_df) < 2) {
    stop('Not enough populated bins to fit residual envelopes.')
  }

  model_low <- stats::lm(q_low ~ depth, data = reg_df)
  model_high <- stats::lm(q_high ~ depth, data = reg_df)

  reg_df$q_central <- (reg_df$q_low + reg_df$q_high) / 2
  model_central <- stats::lm(q_central ~ depth, data = reg_df)

  grid_x <- seq(min(x, na.rm = TRUE), max(x, na.rm = TRUE), length.out = grid_n)
  pred_low_res <- as.numeric(stats::predict(model_low, newdata = data.frame(depth = grid_x)))
  pred_high_res <- as.numeric(stats::predict(model_high, newdata = data.frame(depth = grid_x)))

  lower <- grid_x + pred_low_res
  upper <- grid_x + pred_high_res
  width <- upper - lower

  model_accuracy <- stats::lm(y ~ x)

  list(
    bin_stats = bin_stats,
    used_for_regression = reg_df,
    models = list(
      low = model_low,
      high = model_high,
      central = model_central,
      accuracy = model_accuracy
    ),
    band_curve = data.frame(
      depth = grid_x,
      lower = lower,
      upper = upper,
      width = width
    ),
    summary = list(
      by = by,
      probs = probs,
      depth_range_detected = x_range,
      mean_width_abs = mean(width, na.rm = TRUE),
      mean_half_width_abs = mean(width, na.rm = TRUE) / 2,
      mean_half_width_pct = mean((width / 2) / grid_x, na.rm = TRUE) * 100,
      slope_low = stats::coef(model_low)[2],
      slope_high = stats::coef(model_high)[2],
      slope_central = stats::coef(model_central)[2],
      acc_intercept = stats::coef(model_accuracy)[1],
      acc_slope = stats::coef(model_accuracy)[2],
      acc_r2 = summary(model_accuracy)$r.squared,
      acc_bias_mean = mean(y - x, na.rm = TRUE),
      acc_rmse = sqrt(mean((y - x)^2, na.rm = TRUE)),
      acc_mae = mean(abs(y - x), na.rm = TRUE)
    )
  )
}
