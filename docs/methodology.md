# Methodology Overview

## What this document is for

This repository should be read as a methodological workflow, not just as a site-specific experiment.

The point is not only that a bathymetry estimate was produced. The point is that the workflow was structured into explicit reasoning steps that can be inspected:

- which predictors are constructed,
- why they are compared,
- where the spatial preprocessing branch enters,
- how calibration is separated from validation,
- how uncertainty is described in a way that remains interpretable.

## Core logic

The workflow can be summarized as:

1. start from BOA reflectance data,
2. derive candidate optical predictors,
3. transform predictors into a calibration-friendly space,
4. fit models against a depth reference,
5. validate on held-out data,
6. inspect uncertainty with more structure than a single summary metric.

## Input assumption

The public-facing workflow starts from multispectral layers that are already available in bottom-of-atmosphere reflectance form.

This repository does not focus on upstream conversion steps such as digital-number scaling, top-of-atmosphere conversion, or atmospheric-correction internals. Those steps are intentionally outside scope here.

The methodological focus starts one step later:

- given BOA reflectance layers,
- which optical predictors are worth building,
- how should they be compared,
- and how should their performance and uncertainty be evaluated?

## Candidate predictor design

The workflow deliberately keeps the candidate space small and readable.

It compares four compact predictor configurations:

- one band and one date,
- two bands and one date,
- one band and two dates,
- two bands and two dates.

This design is useful because it tests two distinct questions at the same time:

- does adding spectral information help?
- does adding temporal aggregation help?

That gives a small but interpretable comparison grid instead of an arbitrary stack of features.

## Calibration logic

Once the candidate predictors are built, the workflow samples calibration pixels from the reference depth domain and fits compact regression relationships after transformation.

The design principle here is that calibration should be easy to explain:

- select pixels,
- fit the predictor-to-depth relationship,
- propagate it back over the full raster domain,
- compare branches under the same downstream logic.

## Validation logic

Validation is kept separate from calibration through independent sampling. That matters because it preserves the meaning of the reported scores.

The standard summary metrics remain useful:

- R2,
- RMSE,
- MAE.

But in this repository they are not the whole story.

## Structured uncertainty

The function `ci_band_depth_linear` extends the validation step by fitting residual envelopes across depth.

That changes the interpretation of model quality in an important way:

- not only how wrong the model is on average,
- but also how uncertainty behaves across the depth range.

This is one of the strongest conceptual pieces in the repository because it turns validation into a profile rather than a single number.

## FREO as a workflow branch

The most distinctive part of the repository is the FREO branch.

Instead of treating the input raster as fixed, it introduces a spatial preprocessing hypothesis:

1. identify focal extrema behaviour,
2. convert that behaviour into masks,
3. refill targeted cells iteratively,
4. rebuild the same type of optical predictors,
5. evaluate them under the same calibration and validation framework.

That is a better research structure than simply trying many unrelated variants, because the branch isolates a specific spatial idea while keeping the rest of the workflow comparable.

## Why the project is worth showing

The strongest public-facing message is not that one specific site was processed.

The stronger message is:

- a domain problem was decomposed into reusable functions,
- alternative preprocessing ideas were made comparable,
- the workflow exposes reasoning rather than hiding it inside one large script.
