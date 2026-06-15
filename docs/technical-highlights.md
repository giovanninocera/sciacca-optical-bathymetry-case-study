# Technical Highlights

This page is meant for a quick technical review of the repository.

## Remote-sensing signal design

The workflow starts from PlanetScope SuperDove 8-band imagery. The public repository emphasizes the bands that survived the archived predictor selection:

- Green I,
- Green,
- date-level averaging,
- two-band averaging,
- two-date averaging.

The final public comparison grid stays intentionally compact:

| Predictor family | Question tested |
| --- | --- |
| One-Band / One-Date | How strong is the simplest optical predictor? |
| Two-Band / One-Date | Does adding adjacent green spectral information help? |
| One-Band / Two-Date | Does temporal averaging stabilize the signal? |
| Two-Band / Two-Date | Does combining spectral and temporal averaging improve validation? |

## Bathymetric inversion

The archived workflow transforms reflectance into a calibration-friendly predictor using:

```text
LN = -log(R - R_inf)
```

where `R_inf` is estimated per predictor layer from the minimum valid reflectance with a small offset.

This is useful publicly because it keeps the model explainable: reflectance is not fed into an opaque black-box model; it is transformed, calibrated against multibeam depth, and validated on held-out samples.

## Calibration and validation discipline

The archived workflow uses separate sampling seeds for calibration and validation:

- calibration seed: `888`,
- validation seed: `123`.

That separation is one of the strongest points to mention in a portfolio context because it shows that validation was treated as an independent diagnostic stage.

## Confidence-band diagnostics

The cleaned function `ci_band_depth_linear` turns validation pairs into:

- residual quantile bins by reference depth,
- lower and upper residual envelope models,
- a continuous estimated-depth band,
- RMSE, MAE, bias, slope, R2, and mean half-width.

This makes the output more useful than a single RMSE table because it shows how uncertainty changes with depth.

## FREO preprocessing

FREO stands for focal reflectance extremes operator.

The idea is to identify pixels that repeatedly behave as local reflectance minima or maxima within a moving window. These pixels become mask candidates. The workflow can then replace targeted cells through iterative neighbor-mean filling and rerun the same calibration/validation logic.

The public repository keeps two cleaned functions:

- `moving_window_extrema`,
- `mask_fill`.

Together they show the most distinctive engineering part of the project: a spatial raster heuristic turned into a reusable preprocessing branch.
