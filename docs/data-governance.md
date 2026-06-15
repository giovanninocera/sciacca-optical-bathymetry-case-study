# Data Governance

## Public scope

This repository is intentionally public-safe rather than raw-data complete.

It includes:

- cleaned R method code,
- synthetic demo data,
- compact result summaries,
- aggregate validation audit tables derived from private validation rasters,
- public-safe figures,
- documentation explaining the workflow and its limits.

It excludes:

- original PlanetScope imagery,
- multibeam bathymetry products,
- georeferenced raster intermediates,
- private experiment outputs,
- files that could violate data-provider or project-sharing constraints.

## Why raw rasters are excluded

The associated study depends on satellite imagery and multibeam survey products that may be governed by licensing, access, collaboration, or publication constraints.

Publishing a GitHub repository for CV/portfolio purposes does not require redistributing those source products. The useful public contribution is the workflow logic, not unrestricted access to the original data.

## Public demo data

`data/demo/synthetic_validation_pairs.csv` is artificial.

It is shaped to exercise the confidence-band utility, but it is not exported from the real Sciacca survey and should not be cited as scientific evidence.

## Private workspace convention

Use `data/private/` only for local, non-public experiments. The folder is ignored except for `.gitkeep`.

The `.gitignore` also excludes common raster formats such as:

- `*.tif`
- `*.tiff`
- `*.grd`
- `*.gri`
- `*.aux.xml`

## Before publishing new files

Ask three questions:

1. Does this file contain restricted source data?
2. Could this file enable inverse reconstruction of restricted raster products?
3. Is this file necessary for understanding the public method?

If the answer to the first or second question is yes, do not commit it. If the answer to the third question is no, keep it out of the public repository.

Aggregate metrics are acceptable when they do not expose source raster values or enable spatial reconstruction.
