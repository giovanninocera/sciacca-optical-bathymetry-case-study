# Methodology Overview

## Purpose

This repository should be read as a methodological companion to the Sciacca satellite-derived bathymetry study, not as a full raw-data archive.

The core value is the conversion of a remote-sensing research workflow into explicit, inspectable steps:

- build optical predictors from bottom-of-atmosphere reflectance,
- compare compact spectral and temporal configurations,
- calibrate against multibeam depth reference data,
- validate on held-out samples,
- describe uncertainty as a depth-dependent profile,
- test a focal-extrema preprocessing branch under the same downstream evaluation logic.

## Published-study context

The associated paper studies the Gulf of Sciacca, Sicily, using PlanetScope SuperDove imagery and multibeam echosounder reference data. The paper reports reliable satellite-derived bathymetry between approximately 5 m and 25 m depth, with about +/-6% error at a 95% confidence interval over sandy substrates.

This repository does not republish restricted satellite or multibeam products. Instead, it exposes the reusable parts of the workflow that are appropriate for a public GitHub profile.

## Core workflow

The workflow can be summarized as:

1. start from BOA reflectance layers,
2. derive candidate optical predictors,
3. transform predictors into a calibration-friendly space,
4. fit models against a depth reference,
5. validate on held-out data,
6. inspect uncertainty with more structure than a single summary metric,
7. optionally introduce FREO preprocessing and rerun the same evaluation path.

## Input assumption

The public workflow starts from multispectral layers already available in bottom-of-atmosphere reflectance form.

Upstream steps such as digital-number scaling, top-of-atmosphere conversion, atmospheric correction, image screening, and full geospatial co-registration are intentionally outside the public repository scope.

The methodological focus starts one step later:

- given BOA reflectance layers,
- which optical predictors are worth building,
- how should they be compared,
- and how should their performance and uncertainty be evaluated?

## Candidate predictor design

The candidate space is deliberately small and readable.

It compares four compact predictor configurations:

- one band and one date,
- two bands and one date,
- one band and two dates,
- two bands and two dates.

This design tests two practical questions without turning the project into a feature dump:

- does adding spectral information help?
- does adding temporal aggregation help?

That gives a compact comparison grid that is easier to explain in a CV, interview, or technical review.

## Calibration logic

Calibration samples are drawn from the reference depth domain and used to fit compact predictor-to-depth relationships after transformation.

The design principle is transparency:

- select calibration pixels,
- fit the predictor-depth relationship,
- propagate the fitted relationship back over the raster domain,
- compare all branches with aligned downstream logic.

## Validation logic

Validation is kept separate from calibration through independent sampling. That separation preserves the meaning of the reported scores.

The standard summary metrics remain useful:

- R2,
- RMSE,
- MAE.

But the repository does not stop there, because a single scalar metric can hide depth-dependent behaviour.

## Structured uncertainty

The function `ci_band_depth_linear` extends the validation step by fitting residual envelopes across depth.

That changes the interpretation of model quality:

- not only how wrong the model is on average,
- but also how uncertainty behaves across the depth range.

This is one of the strongest public-facing pieces of the repository because it turns validation into a profile rather than a single number.

## FREO as a workflow branch

FREO means focal reflectance extremes operator.

The branch introduces a spatial preprocessing hypothesis:

1. identify focal extrema behaviour,
2. convert that behaviour into masks,
3. refill targeted cells iteratively,
4. rebuild optical predictors,
5. evaluate them under the same calibration and validation framework.

This structure is stronger than trying many unrelated variants because it isolates one idea while keeping the evaluation path comparable.

The public repository emphasizes the conservative FREO branch, because its archived metrics are audited and safe to present. Aggressive variants remain implementation options, but should not be presented as headline claims without rechecking the original export path.

## What to emphasize publicly

For portfolio and CV use, the strongest message is:

- the project connects remote sensing, coastal geomorphology, and reproducible R workflow design,
- the code separates scientific reasoning into reusable functions,
- validation is treated as a diagnostic stage rather than a single score,
- public materials are prepared with data-governance constraints in mind.
