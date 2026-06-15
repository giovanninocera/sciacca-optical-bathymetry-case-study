# Workflow Architecture

## Framing

The repository is best understood as a workflow architecture rather than as a single model.

The central design choice is to keep the downstream evaluation stable while varying the upstream feature construction and preprocessing logic. That makes comparisons easier to interpret and easier to defend publicly.

## Baseline branch

The baseline branch follows a compact optical bathymetry workflow:

1. start from BOA reflectance layers,
2. derive a small set of candidate predictors,
3. transform the predictors,
4. calibrate against a multibeam depth reference,
5. validate on a separate sample,
6. summarize both scalar metrics and depth-dependent residual behaviour.

The candidate predictors compare:

- one band vs two bands,
- one date vs two dates.

That gives a minimal but informative design space.

## FREO branch

The FREO branch adds a spatial preprocessing stage before calibration:

1. identify focal extrema behaviour in selected raster bands,
2. convert that behaviour into masks,
3. refill masked cells iteratively,
4. rebuild derived predictors,
5. run the same calibration and validation logic as in the baseline branch.

This matters because the branch is not a different evaluation framework. It is a preprocessing hypothesis tested inside the same evaluation framework.

## Public-safe architecture

The public repository intentionally exposes the reusable layers and excludes restricted source products.

| Layer | Public artifact |
| --- | --- |
| Workflow explanation | `README.md`, `docs/methodology.md` |
| Validation diagnostics | `src/confidence_band.R`, synthetic demo data |
| FREO preprocessing logic | `src/freo_mask_extrema.R`, `src/freo_mask_fill.R` |
| Archived public summaries | `results/*.csv`, `figures/*.png` |
| Data governance | `data/README.md`, `docs/data-governance.md` |

## Why the architecture matters

This structure does four useful things:

- isolates where the methodological novelty lives,
- keeps branch comparisons honest,
- makes the code easier to explain in terms of reusable functions,
- lets the repository function as a portfolio artifact without leaking restricted geospatial data.

## Practical reading order

If someone wants to understand the project quickly, the most useful order is:

1. `README.md`
2. `docs/function-index.md`
3. `docs/methodology.md`
4. `src/`
5. `results/audited_summary.csv`
