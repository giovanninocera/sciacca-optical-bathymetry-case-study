# GitHub Publishing Guide

## Repository status

This repository is designed to be public, provided that restricted source products remain excluded.

It includes:

- cleaned R workflow functions,
- synthetic demo data,
- public-safe figures,
- compact archived metric summaries,
- extended confidence-band audit tables,
- documentation for methodology, functions, data governance, and CV/LinkedIn reuse,
- citation metadata through `CITATION.cff`,
- a lightweight GitHub Actions check for the synthetic demo.

## Recommended GitHub settings

Use this repository description:

```text
R workflow for satellite-derived bathymetry in the Gulf of Sciacca: PlanetScope SuperDove predictors, multibeam validation, confidence bands, and FREO raster preprocessing.
```

Suggested topics:

```text
remote-sensing, bathymetry, satellite-derived-bathymetry, planetscope, superdove, multibeam, geospatial, raster, r, terra, coastal-mapping
```

Suggested social preview:

```text
assets/github-social-preview.png
```

## Upload checklist

Before pushing public:

- Confirm no restricted rasters were added under `data/`, `figures/`, or any untracked directory.
- Confirm `.gitignore` still excludes `*.tif`, `*.tiff`, raw data, and `data/private/*`.
- Confirm public figures cannot be used to reconstruct restricted source rasters.
- Confirm the author name and GitHub profile name are correct in `AUTHORS.md`, `LICENSE`, and `CITATION.cff`.
- Run the synthetic demo locally.
- Push to GitHub and check that the `R demo check` action passes.

Current local note: if GitHub CLI is not installed, create the repository in the GitHub web UI or install/authenticate `gh`, then add the remote and push.

## Manual publish commands

If the repository is created from the GitHub web UI as:

```text
https://github.com/giovanninocera/sciacca-optical-bathymetry-case-study
```

then publish the local `main` branch with:

```powershell
git remote add origin https://github.com/giovanninocera/sciacca-optical-bathymetry-case-study.git
git push -u origin main
```

If `origin` already exists later, use:

```powershell
git remote set-url origin https://github.com/giovanninocera/sciacca-optical-bathymetry-case-study.git
git push -u origin main
```

## Suggested first commit message

```text
Prepare Sciacca optical bathymetry workflow for public release
```

## Suggested README excerpt for CV or portfolio links

Public companion repository for a Remote Sensing 2026 optical bathymetry study in the Gulf of Sciacca. The project presents reusable R functions for validation diagnostics and focal-extrema raster preprocessing, with synthetic demo data, public-safe figures, audited summary metrics, and data-governance notes.
