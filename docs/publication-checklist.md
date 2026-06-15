# Publication Checklist

## Ready for public GitHub

- MIT license is present.
- Author metadata is present in `AUTHORS.md`.
- Citation metadata is present in `CITATION.cff`.
- Restricted rasters are excluded by `.gitignore`.
- Demo data is synthetic and marked as synthetic.
- Public-safe result tables are compact and documented.
- README links the repository to the associated Remote Sensing paper.
- A lightweight GitHub Actions workflow runs the synthetic R demo.
- Original private workflow scripts are mapped in `docs/original-workflow-map.md`.
- Extended validation diagnostics are documented in `docs/validation-audit.md`.

## Final checks before first push

- Confirm the GitHub account name and repository URL after creation.
- Confirm public figures are acceptable for public release.
- Confirm no new untracked private files exist.
- Run `git status --short` from the repository root.
- Run `Rscript -e 'source("scripts/demo_confidence_band.R")'`.

## Claims that are safe to make

- The repository is a public-safe companion to a published optical bathymetry study.
- The paper reports reliable results between approximately 5 m and 25 m depth with about +/-6% error at the 95% confidence interval over sandy substrates.
- The repository includes archived public-safe validation summaries for baseline and conservative FREO branches.
- The repository includes experimental aggressive FREO audit rows, clearly labelled as experimental.
- The repository demonstrates R geospatial workflow design, validation diagnostics, and focal-extrema raster preprocessing.

## Claims to avoid

- Do not claim full raw-data reproducibility unless restricted PlanetScope and multibeam source products are available.
- Do not claim aggressive FREO as a headline improvement without rechecking the original export path.
- Do not imply the method is universally accurate across all depths, water conditions, or substrate types.
