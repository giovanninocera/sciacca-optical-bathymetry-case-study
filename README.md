# Sciacca Optical Bathymetry Workflow

![R workflow](https://img.shields.io/badge/R-workflow-276DC3)
![Remote sensing](https://img.shields.io/badge/domain-remote%20sensing-0E7C61)
![License: MIT](https://img.shields.io/badge/license-MIT-black)
![Demo data](https://img.shields.io/badge/data-synthetic%20demo-lightgrey)

Function-driven companion repository for a satellite-derived bathymetry study in the Gulf of Sciacca, Sicily.

This project is linked to the published article:

> Nocera, G. A.; Lo Presti, V.; Sulli, A.; Maltese, A. (2026). "Improving the Accuracy of Optical Satellite-Derived Bathymetry Through High Spatial, Spectral, and Temporal Resolutions." Remote Sensing, 18(2), 270. https://doi.org/10.3390/rs18020270

The paper shows how high-spatial, high-spectral, and high-temporal-resolution PlanetScope SuperDove imagery can support nearshore bathymetry when calibrated and validated against multibeam echosounder data. The repository focuses on the reusable workflow logic: feature construction, calibration/validation separation, confidence-band diagnostics, and focal-extrema raster preprocessing.

## At a glance

| Area | Summary |
| --- | --- |
| Study setting | Gulf of Sciacca, southern Sicily, Italy |
| Research problem | Satellite-derived bathymetry in optically complex shallow coastal water |
| Satellite source | PlanetScope SuperDove 8-band imagery |
| Reference data | Multibeam bathymetry used for calibration and validation |
| Public code focus | R functions for validation diagnostics and focal-extrema preprocessing |
| Public data policy | No restricted satellite or multibeam rasters are committed |
| Demo support | Synthetic validation pairs for a local confidence-band check |

## Why this repository is worth showing

Many research codebases are difficult to evaluate because the core reasoning is buried inside long project scripts. This repository presents the work as a readable methodological asset:

- compact functions instead of a script dump,
- explicit separation between calibration and validation,
- interpretable comparison of one-band/two-band and one-date/two-date predictors,
- a focal reflectance extremes operator (FREO) branch that can be compared against the same downstream validation logic,
- public-safe figures and summary metrics that make the project understandable without exposing restricted geospatial products.

## Best archived validation summaries

The tables below summarize audited public-safe outputs staged from the archived workspace. They are repository-level validation summaries, not a replacement for the full paper.

| Branch | Best configuration | R2 | RMSE (m) | MAE (m) |
| --- | --- | ---: | ---: | ---: |
| Baseline pipeline | Two-Band / Two-Date | 0.946 | 0.863 | 0.680 |
| FREO conservative | Two-Band / Two-Date | 0.950 | 0.830 | 0.654 |

The associated paper reports reliable satellite-derived bathymetry between approximately 5 m and 25 m depth, with about +/-6% error at the 95% confidence interval over sandy substrates.

For a deeper technical audit, see `docs/validation-audit.md` and `results/confidence_band_audit.csv`. Experimental aggressive FREO rows are kept there, clearly labelled as experimental rather than used as the public headline.

## Workflow

```mermaid
flowchart LR
  A["BOA reflectance layers"] --> B["Optical predictor design"]
  B --> C["Calibration against multibeam depth"]
  C --> D["Held-out validation"]
  D --> E["Depth-dependent confidence bands"]
  B --> F["FREO focal-extrema masks"]
  F --> G["Iterative mask fill"]
  G --> C
```

The baseline branch compares compact predictor configurations:

- One-Band / One-Date
- Two-Band / One-Date
- One-Band / Two-Date
- Two-Band / Two-Date

The FREO branch adds a spatial preprocessing hypothesis before the same calibration and validation stages. This keeps branch comparisons interpretable.

## Key functions

| Function | File | What it contributes |
| --- | --- | --- |
| `ci_band_depth_linear` | `src/confidence_band.R` | Builds depth-dependent residual envelopes and reports validation diagnostics beyond a single RMSE value. |
| `moving_window_extrema` | `src/freo_mask_extrema.R` | Counts how often pixels behave as focal minima or maxima across a moving window. |
| `mask_fill` | `src/freo_mask_fill.R` | Applies conservative/aggressive extrema masks and iteratively refills targeted raster cells. |

## Figures

| Baseline validation | FREO conservative validation |
| --- | --- |
| ![Baseline validation](figures/validation_baseline.png) | ![FREO conservative validation](figures/validation_freo_conservative.png) |

| Reflectance vs multibeam |
| --- |
| ![Reflectance vs multibeam](figures/reflectance_vs_multibeam.png) |

## Quick start

Run the synthetic validation demo from the repository root:

```r
source("scripts/demo_confidence_band.R")
```

Expected behaviour:

- loads `src/confidence_band.R`,
- reads `data/demo/synthetic_validation_pairs.csv`,
- prints the confidence-band summary returned by `ci_band_depth_linear`.

The demo uses synthetic data only. It exists to make the validation utility easy to inspect without publishing restricted rasters or survey data.

## Repository structure

```text
.
|-- data/
|   |-- demo/              # synthetic public-safe demo data
|   `-- private/           # local placeholder, ignored except .gitkeep
|-- assets/                # GitHub social preview and repository visuals
|-- docs/                  # methodology, workflow notes, CV/GitHub material
|-- figures/               # public-safe supporting visuals
|-- results/               # compact audited metric tables
|-- scripts/               # staging and demo entry points
|-- src/                   # reusable R functions
|-- AUTHORS.md
|-- CITATION.cff
|-- LICENSE
`-- README.md
```

## Documentation map

- `docs/methodology.md` explains the scientific workflow.
- `docs/workflow-architecture.md` summarizes the baseline and FREO branches.
- `docs/technical-highlights.md` gives a quick technical review of the signal design, inversion, and validation logic.
- `docs/original-workflow-map.md` maps the private archived scripts to the public repository.
- `docs/validation-audit.md` explains headline vs experimental validation results.
- `docs/function-index.md` maps the reusable functions.
- `docs/data-governance.md` states what is intentionally excluded from the public repository.
- `docs/cv-linkedin-material.md` contains ready-to-adapt CV, LinkedIn, and GitHub copy.
- `docs/github-publishing-guide.md` lists final upload steps.

## Data and reproducibility scope

The repository is intentionally not a full raw-data archive. Restricted satellite imagery, multibeam products, and georeferenced rasters are excluded. The public value is the cleaned workflow logic and the way the research method is communicated.

Use the code and documentation to inspect:

- how the validation diagnostics are structured,
- how the FREO branch is implemented,
- how public-safe figures and metrics can support a portfolio-grade research repository.

## Citation

If this workflow is useful, cite the associated paper:

```text
Nocera, G. A.; Lo Presti, V.; Sulli, A.; Maltese, A. (2026).
Improving the Accuracy of Optical Satellite-Derived Bathymetry Through High Spatial,
Spectral, and Temporal Resolutions. Remote Sensing, 18(2), 270.
https://doi.org/10.3390/rs18020270
```

The repository itself is released under the MIT License.
