# Workflow Architecture

## Framing

The repository is best understood as a workflow architecture rather than as a single model.

The central design choice is to keep the downstream evaluation stable while varying the upstream feature construction and preprocessing logic. That makes comparisons easier to interpret.

## Baseline branch

The baseline branch follows a compact optical bathymetry workflow:

1. start from BOA reflectance layers,
2. derive a small set of candidate predictors,
3. transform the predictors,
4. calibrate against a reference depth source,
5. validate on a separate sample.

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

This is important because it preserves comparability. The branch is not a different evaluation framework; it is a different preprocessing hypothesis inside the same evaluation framework.

## Why the architecture matters

This structure does three useful things:

- it isolates where the methodological novelty lives,
- it keeps branch comparisons honest,
- it makes the code easier to explain in terms of reusable functions.

## Practical reading order

If someone wants to understand the project quickly, the most useful order is:

1. `README.md`
2. `docs/function-index.md`
3. `docs/methodology.md`
4. `src/`
