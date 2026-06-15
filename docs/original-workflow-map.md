# Original Workflow Map

This page maps the archived private workspace to the public repository.

The original workspace contained a complete runnable project with raw/intermediate rasters, metadata, plotting scripts, and FREO branch outputs. The public repository intentionally extracts only the workflow logic, public-safe figures, and compact metric summaries.

## Original workspace layout

| Original area | Purpose | Public handling |
| --- | --- | --- |
| `SCIACCA/DATA/` | PlanetScope inputs, BOA/TOA rasters, bathymetry rasters, masks, validation rasters | Excluded |
| `SCIACCA/SCRIPT/` | Main baseline workflow scripts | Mapped into documentation and cleaned functions |
| `SCIACCA/+/` | Helper functions and spectral-index utilities | Referenced conceptually; not copied wholesale |
| `SCIACCA/DATA/freo/` | FREO branch scripts, masks, filled layers, branch validation rasters | Mapped into cleaned FREO functions and public summaries |
| `SCIACCA/img*` | Figures generated for analysis and validation | Only selected public-safe figures staged |

## Main script sequence

| Script | Original role | Public counterpart |
| --- | --- | --- |
| `Sciacca_01.r` | Convert PlanetScope digital numbers to TOA reflectance and prepare BOA reflectance layers | Described in `docs/methodology.md`; raw conversion is outside public scope |
| `Sciacca_02.r` | Build four best reflectance predictors, calibrate against multibeam depth, validate on held-out pixels | Summarized in `README.md`, `docs/workflow-architecture.md`, and `results/*.csv` |
| `Sciacca_03.r` | Compute depth-dependent confidence interval diagnostics | Cleaned into `src/confidence_band.R` |
| `Sciacca_04.r` | Produce reflectance-vs-multibeam density plots by PlanetScope band | Public-safe figure staged as `figures/reflectance_vs_multibeam.png` |
| `Sciacca_05.r` | Produce validation plots with confidence bands and slope diagnostics | Public-safe validation figures staged under `figures/` |

## FREO branch sequence

| Script | Original role | Public counterpart |
| --- | --- | --- |
| `freo_01.r` | Clip to sandy substrate and count focal minima/maxima in selected bands | Cleaned into `src/freo_mask_extrema.R` |
| `freo_02.r` | Build conservative/aggressive masks and iteratively fill target cells | Cleaned into `src/freo_mask_fill.R` |
| `freo_03.r` | Rebuild predictors and rerun calibration/validation for FREO branches | Summarized in result tables |
| `freo_04.r` | Compute validation metrics for baseline, conservative, aggressive, and polynomial aggressive outputs | Captured in `results/confidence_band_audit.csv` with release-role labels |
| `freo_05.r` | Generate FREO validation plots | Public-safe conservative plots staged under `figures/` |

## Design choices retained publicly

- PlanetScope SuperDove 8-band structure is documented, including the central role of the Green I and Green bands.
- Predictor comparisons remain compact: one-band/one-date, two-band/one-date, one-band/two-date, two-band/two-date.
- Calibration and validation use separate random seeds in the archived workflow.
- Depth estimation uses a transformed reflectance predictor of the form `-log(R - R_inf)`.
- Confidence-band diagnostics use residual quantiles by depth bins.
- FREO remains a distinct preprocessing hypothesis, not a separate validation framework.

## What is intentionally not public

The following are excluded from the public repository:

- original PlanetScope rasters and metadata,
- multibeam bathymetry rasters,
- mask rasters and filled branch rasters,
- validation raster stacks,
- complete private working-directory scripts with hard-coded local paths.

The public version is therefore not a raw-data reproduction package. It is a reusable, reviewable companion workflow.
