# Methodology Overview

## Project framing

The original workspace was built as a research workflow, not as a public repository. It mixed scripts, heavy rasters, generated plots, and local path assumptions in a single directory. This case study reorganizes the sharable part of that work into a cleaner public narrative.

## Core pipeline

### 1. Reflectance preparation

The workflow starts from PlanetScope multispectral imagery and converts digital numbers to reflectance using image metadata. The original code supports top-of-atmosphere conversion and an image-specific correction step that estimates a bottom-of-atmosphere product.

### 2. Candidate feature design

Several shallow-water optical predictors are tested. The archived workflow compares:

- one band, one date,
- two bands, one date,
- one band, two dates,
- two bands, two dates.

This creates a compact comparison between spectral complexity and temporal aggregation.

### 3. Calibration against multibeam

The bathymetry model is calibrated against a private multibeam reference over a restricted analysis mask. The baseline workflow applies a log transform to the reflectance-derived predictors and fits linear models against sampled multibeam pixels.

### 4. Validation

A separate random seed is used for held-out validation points. Reported metrics include:

- coefficient of determination (R2),
- root mean squared error (RMSE),
- mean absolute error (MAE).

### 5. FREO branch

The FREO branch applies focal-extrema logic to selected bands, then uses mask-and-fill operations to generate conservative and aggressive alternatives before calibration. This branch is the most distinctive part of the project because it moves beyond straightforward feature stacking and introduces a structured raster filtering idea.

## Public summary policy

Only the baseline and conservative FREO results are treated as audited in this repository. The archived aggressive branch remains available in the private workspace, but it should not be promoted publicly until its metric export path is cleaned and rechecked.
