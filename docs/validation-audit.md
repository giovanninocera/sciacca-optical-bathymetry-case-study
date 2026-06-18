# Validation Audit

This page explains the metric tables and the extended archived audit.

## Headline table

The repository front page uses the conservative headline:

| Branch | Best configuration | R2 | RMSE (m) | MAE (m) |
| --- | --- | ---: | ---: | ---: |
| Baseline pipeline | Two-Band / Two-Date | 0.946 | 0.863 | 0.680 |
| FREO conservative | Two-Band / Two-Date | 0.950 | 0.830 | 0.654 |

Both rows are straightforward branch comparisons from archived validation summaries.

## Confidence-band audit table

`results/confidence_band_audit.csv` adds confidence-band diagnostics computed from archived validation rasters in the private workspace.

Columns:

- `acc_r2`: R2 from the linear accuracy relation between estimated depth and multibeam depth.
- `acc_slope`: slope of estimated depth against multibeam depth.
- `bias_m`: mean estimated-minus-reference error.
- `rmse_m`: root mean squared error.
- `mae_m`: mean absolute error.
- `mean_half_width_pct`: average half-width of the 5th-95th percentile residual envelope, expressed as a percent of depth.
- `release_role`: whether the row is part of the headline or an experimental archived branch.

## Experimental branches

The aggressive FREO branches are kept in the audit table because they are technically informative:

| Branch | Best configuration | R2 | RMSE (m) | Mean half-width (%) |
| --- | --- | ---: | ---: | ---: |
| FREO aggressive linear | Two-Band / Two-Date | 0.958 | 0.760 | 6.42 |
| FREO aggressive poly2 | Two-Band / Two-Date poly2 | 0.966 | 0.688 | 5.97 |

These are deliberately not the README headline. They should be treated as experimental archived results because the original aggressive script mixes linear and polynomial export steps in a way that deserves a dedicated rerun before making strong claims.

## Interpretation

The conservative branch improves the archived baseline summary. Additional aggressive FREO experiments show stronger archived scores, but they remain clearly labelled as experimental pending a dedicated reproducibility pass.

The aggressive branch should not be described as the final best model without a dedicated rerun.
