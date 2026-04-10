# Sciacca Optical Bathymetry Case Study

A public-safe geospatial case study on shallow-water satellite-derived bathymetry near Sciacca, Sicily.

This repository was carved out of a much larger private research workspace. It is intentionally selective: it keeps the reasoning, the strongest figures, audited metrics, and cleaned method code, while excluding restricted multibeam bathymetry and heavy georeferenced rasters.

## Release position

A smaller subset of the original data is not automatically safe to publish.

A subset is publishable only if both conditions are true:

1. you have the right to redistribute it, and
2. it does not expose or allow practical reconstruction of restricted survey content.

For that reason, this repository does **not** rely on a real public subset of the original multibeam or raster stack. Instead, it ships a synthetic demo dataset for code walkthroughs and keeps the real study inputs out of the public release.

## What this repository shows

- a compact bathymetry-estimation workflow narrative,
- selected portfolio-grade figures,
- audited summary metrics from the archived workspace,
- cleaned R implementations of the most distinctive method components,
- a synthetic toy dataset for local demos without private dependencies.

## Workflow summary

1. Convert PlanetScope digital numbers to top-of-atmosphere reflectance.
2. Derive bottom-of-atmosphere reflectance through an image-specific correction workflow.
3. Build candidate reflectance features for shallow-water bathymetry estimation.
4. Calibrate optical depth estimates against a private multibeam reference over a sand-only mask.
5. Validate against held-out multibeam pixels and compare feature combinations.
6. Explore a FREO branch that uses focal extrema masks and iterative fill operations before calibration.

## Audited findings

The public-facing summary below includes only results that can be traced cleanly to archived metric exports.

| Variant | Best configuration | R2 | RMSE (m) | MAE (m) |
| --- | --- | ---: | ---: | ---: |
| Baseline pipeline | Two-Band \| Two-Date | 0.946 | 0.863 | 0.680 |
| FREO conservative | Two-Band \| Two-Date | 0.950 | 0.830 | 0.654 |

The aggressive FREO branch is intentionally excluded from the main claims in this repository because its archived metric export path still needs a cleanup pass.

## Figures

Reflectance behaviour against multibeam depth:

![Reflectance vs multibeam](figures/reflectance_vs_multibeam.png)

Baseline validation:

![Baseline validation](figures/validation_baseline.png)

FREO conservative validation:

![FREO conservative validation](figures/validation_freo_conservative.png)

## Demo data

The folder `data/demo/` contains a synthetic validation dataset that mimics the structure of optical-vs-reference depth pairs without exposing real survey data.

Quick local check from the repository root:

```r
source("scripts/demo_confidence_band.R")
```

## Repository layout

- `docs/`: methodology, governance notes, and release policy.
- `figures/`: public-safe portfolio figures.
- `results/`: audited summary tables derived from archived outputs.
- `src/`: cleaned R implementations of the most distinctive method components.
- `scripts/`: local maintenance and demo scripts.
- `data/demo/`: synthetic example data.
- `data/private/`: placeholder for non-public local experiments only.

## What is intentionally not included

- Raw PlanetScope rasters.
- Private multibeam bathymetry.
- Full georeferenced intermediate products.
- Full end-to-end reproducibility for the original study area.

That omission is deliberate. This is a public case study, not a raw data release.
