# Source Code Notes

The `src/` folder contains cleaned workflow functions extracted from the larger archived workspace.

These files are not meant to be a complete turn-key package. They surface the most reusable and conceptually interesting parts of the workflow:

- validation diagnostics,
- focal-extrema detection,
- mask-based raster replacement.

## Files

| File | Main function | Requires | Role |
| --- | --- | --- | --- |
| `confidence_band.R` | `ci_band_depth_linear` | base R / `stats` | Builds depth-dependent validation envelopes and summary metrics. |
| `freo_mask_extrema.R` | `moving_window_extrema` | `terra` | Counts focal minima/maxima behaviour across raster windows. |
| `freo_mask_fill.R` | `mask_fill` | `terra` | Applies extrema masks and iteratively fills targeted cells. |

## Scope

The goal is to make the workflow logic readable and discussable, not to dump every historical script into the repository.

This folder keeps three reusable parts of the workflow separate from project-specific data:

- function-oriented R workflow design,
- geospatial raster processing,
- validation diagnostics,
- separation between reusable logic and restricted project-specific data.
