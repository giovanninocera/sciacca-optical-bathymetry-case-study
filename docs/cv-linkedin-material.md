# CV, LinkedIn, and GitHub Material

Use this page as a copy bank. Adapt wording to the target: academic CV, industry CV, LinkedIn, GitHub profile, or interview.

## One-line project title

Satellite-derived bathymetry workflow for the Gulf of Sciacca using PlanetScope SuperDove imagery, multibeam validation, and reusable R geospatial functions.

## Short CV bullet options

- Developed an R-based optical bathymetry workflow linking PlanetScope SuperDove reflectance predictors with multibeam depth validation for the Gulf of Sciacca, Sicily.
- Built reusable validation diagnostics for satellite-derived bathymetry, including depth-dependent residual confidence bands beyond standard RMSE/MAE reporting.
- Implemented a focal reflectance extremes operator (FREO) branch to detect and mitigate localized raster artifacts before bathymetric calibration.
- Compared one-band/two-band and one-date/two-date optical predictor configurations under a consistent calibration and held-out validation framework.
- Prepared a public-safe research repository with cleaned R functions, synthetic demo data, audited summary metrics, figures, citation metadata, and data-governance notes.
- Mapped a private research workspace into a public-safe repository by separating reusable workflow logic from restricted satellite and multibeam source products.

## Stronger CV project entry

**Satellite-Derived Bathymetry, Gulf of Sciacca - R / Remote Sensing / Geospatial Analysis**

Converted a published optical bathymetry study into a public, portfolio-ready workflow repository. The project links PlanetScope SuperDove multispectral imagery with multibeam bathymetry validation, compares spectral and temporal averaging strategies, and includes reusable R functions for depth-dependent validation diagnostics and focal-extrema raster preprocessing. Public materials exclude restricted rasters while preserving the methodological logic, archived metric summaries, and synthetic demo data.

## Academic CV wording

**Research software and reproducibility companion for optical satellite-derived bathymetry**

Developed and documented reusable R workflow components supporting the study "Improving the Accuracy of Optical Satellite-Derived Bathymetry Through High Spatial, Spectral, and Temporal Resolutions" (Remote Sensing, 2026). The repository emphasizes transparent predictor construction, calibration/validation separation, depth-dependent uncertainty diagnostics, and focal reflectance extrema preprocessing while respecting satellite and bathymetric data restrictions.

## Industry CV wording

**Geospatial remote-sensing workflow engineering**

Designed a public-safe R workflow for shallow-water bathymetry estimation from multispectral satellite imagery. The project demonstrates geospatial data engineering, model validation, uncertainty diagnostics, raster preprocessing, documentation, and responsible handling of restricted scientific datasets.

## GitHub repository description

R workflow for satellite-derived bathymetry in the Gulf of Sciacca: PlanetScope SuperDove predictors, multibeam validation, confidence bands, and FREO raster preprocessing.

## GitHub pinned-repo blurb

Public companion workflow for a Remote Sensing 2026 optical bathymetry study. Includes cleaned R functions, synthetic demo data, validation summaries, and documentation for satellite-derived bathymetry with PlanetScope SuperDove and multibeam reference data.

## LinkedIn post draft

I prepared a public companion repository for our 2026 Remote Sensing study on satellite-derived bathymetry in the Gulf of Sciacca.

The work focuses on estimating shallow-water bathymetry from high-resolution PlanetScope SuperDove imagery, calibrated and validated against multibeam measurements. The published study reports reliable results between approximately 5 m and 25 m depth, with about +/-6% error at the 95% confidence interval over sandy substrates.

For the repository, I focused on what can be made useful and public: cleaned R functions, validation diagnostics, a focal reflectance extremes operator workflow branch, synthetic demo data, figures, and clear data-governance notes. The goal is not to expose restricted raster products, but to make the methodological reasoning inspectable and reusable.

Repository focus:

- optical predictor design across bands and dates,
- calibration and held-out validation,
- depth-dependent confidence-band diagnostics,
- focal-extrema raster preprocessing,
- public-safe research documentation.

The public headline uses conservative validation summaries. I also documented stronger aggressive FREO experiments as archived experimental results, which keeps the repository technically interesting without overclaiming.

## Interview narrative

The key engineering decision was to separate the project into reusable reasoning blocks instead of presenting it as one long research script. I treated validation as a first-class component, not only as a final metric table. I also separated public-safe workflow logic from restricted geospatial products, which made the repository appropriate for GitHub without compromising data access constraints.

## Skills demonstrated

| Skill area | Evidence in repository |
| --- | --- |
| Remote sensing | PlanetScope SuperDove optical bathymetry workflow |
| Geospatial analysis | Raster preprocessing, focal windows, mask-driven fill logic |
| Scientific validation | Calibration/validation separation, RMSE/MAE/R2, confidence bands |
| R programming | Function-oriented implementation with `terra`-based raster utilities |
| Research communication | README, methodology notes, citation metadata, public-safe scope |
| Data governance | Restricted raster exclusion and synthetic demo data |

## Cautious wording to avoid overclaiming

Use:

- "associated with a published study"
- "public-safe companion workflow"
- "archived validation summaries"
- "approximately +/-6% error reported in the paper"

Avoid:

- "fully reproducible raw-data pipeline" unless restricted source products are available,
- "production bathymetry service",
- "universally accurate to 25 m",
- "FREO always improves performance" without branch-specific validation.
