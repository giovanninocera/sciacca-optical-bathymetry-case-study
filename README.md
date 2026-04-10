# Sciacca Optical Bathymetry Workflow

This repository presents a function-driven workflow for shallow-water optical bathymetry using multispectral imagery, calibration logic, and validation-oriented reasoning.

The project originates from a specific study area near Sciacca, Sicily, but the public value of the repository is not the site itself. The real value is the workflow design:

- how reflectance predictors are built,
- how candidate transformations are compared,
- how calibration and validation are separated,
- how raster filtering ideas are turned into reusable functions,
- how uncertainty is summarized in a way that is more informative than a single metric alone.

## What this repository is really about

The guiding question is simple:

How do you turn a remote-sensing experiment into a workflow that can be explained, inspected, and reused?

This repository answers that by focusing on functions and reasoning rather than on a long sequence of opaque scripts.

The workflow is organized as a clear chain:

1. start from BOA reflectance layers,
2. define optical predictors,
3. calibrate against a depth reference,
4. validate on held-out samples,
5. inspect uncertainty,
6. test an alternative preprocessing branch based on focal-extrema masks and iterative fill operations.

## Main functions

### `ci_band_depth_linear`

File: `src/confidence_band.R`

Purpose:
- build depth-dependent residual envelopes,
- summarize model behaviour beyond RMSE alone,
- estimate bias, slope, and confidence-band width as functions of depth.

Why it matters:
- it turns validation into a structured diagnostic stage instead of a single score.

### `moving_window_extrema`

File: `src/freo_mask_extrema.R`

Purpose:
- scan raster layers with a moving window,
- count how often a pixel behaves as a local minimum or maximum,
- convert a spatial heuristic into a reusable raster operator.

Why it matters:
- this is the most distinctive function in the repository because it adds a spatial decision layer rather than only another regression step.

### `mask_fill`

File: `src/freo_mask_fill.R`

Purpose:
- apply conservative or aggressive replacement masks,
- iteratively refill targeted cells using neighbour means,
- generate alternative filtered inputs for downstream calibration.

Why it matters:
- it turns the extrema logic into a genuine workflow branch that can be compared empirically.

## Workflow architecture

The workflow can be read as four stacked layers:

1. signal preparation,
2. feature design,
3. calibration and validation,
4. workflow branching.

The baseline branch compares compact optical predictors built from one-band vs two-band and one-date vs two-date combinations.

The FREO branch adds a preprocessing hypothesis: detect focal extrema, build masks, refill selected cells, and then push the derived layers through the same calibration and validation logic. That makes branch comparisons easier to interpret because the downstream evaluation remains aligned.

## Why this is worth showing

Many geospatial repositories publish either raw scripts or polished figures with too little explanation between them. This project is stronger when presented as a reasoning system:

- a set of explicit transformations,
- a compact comparison of competing hypotheses,
- a validation routine,
- and a small number of reusable functions that carry the distinctive part of the workflow.

That is the angle this repository emphasizes.

## Results, kept compact

The detailed summary tables live in `results/`, but they are intentionally secondary to the function and workflow design.

Two high-level observations are enough on the front page:

- the baseline workflow already performs strongly,
- the conservative FREO branch improves the best archived validation scores.

## Documentation map

Start here if you want the technical logic quickly:

- `docs/function-index.md`
- `docs/workflow-architecture.md`
- `docs/methodology.md`
- `src/`

## Demo

A small synthetic validation dataset is included for local checks:

- `data/demo/synthetic_validation_pairs.csv`
- `scripts/demo_confidence_band.R`

Run from the repository root:

```r
source("scripts/demo_confidence_band.R")
```

## Repository structure

- `src/`: cleaned workflow functions
- `docs/`: theory, architecture, and function notes
- `results/`: compact summary tables
- `data/demo/`: synthetic example data
- `scripts/`: simple local entry points
- `figures/`: supporting visuals
