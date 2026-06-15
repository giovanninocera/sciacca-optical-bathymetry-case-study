# Function Index

This repository is intentionally organized around functions rather than around a long sequence of ad hoc scripts.

## 1. Confidence-band diagnostics

File: `src/confidence_band.R`

Main function:
- `ci_band_depth_linear`

What it does:
- bins the validation data by reference depth,
- estimates lower and upper residual quantiles within each bin,
- fits linear envelopes to those residual profiles,
- reconstructs depth-dependent confidence bands in estimate space,
- reports slope, bias, RMSE, MAE, and average half-width.

Why it is useful:
- it makes validation interpretable across depth instead of collapsing everything into one scalar metric.

## 2. Focal-extrema counting

File: `src/freo_mask_extrema.R`

Main function:
- `moving_window_extrema`

What it does:
- applies a moving window to selected raster bands,
- computes focal minima or maxima,
- counts how often each pixel is equal to the local extremum across valid window placements.

Why it is useful:
- it converts a qualitative spatial intuition into a measurable raster criterion.

## 3. Mask-driven fill strategy

File: `src/freo_mask_fill.R`

Main function:
- `mask_fill`

What it does:
- builds target masks from extrema-count rasters,
- supports a conservative mode and an aggressive mode,
- replaces targeted cells iteratively using neighbour means,
- exports filtered layers that can be re-used by the same downstream calibration logic.

Why it is useful:
- it is the bridge between the spatial heuristic and the model-comparison stage.

## Design principle

Each function isolates one reasoning step:

- diagnose uncertainty,
- identify spatial extrema behaviour,
- transform raster inputs in a controlled and comparable way.

That separation is the main engineering improvement over the original working directory structure.
