# Validation Audit

This page explains the public metric tables and the extended archived audit.

## Public headline table

The repository front page uses the conservative public headline:

| Branch | Best configuration | R2 | RMSE (m) | MAE (m) |
| --- | --- | ---: | ---: | ---: |
| Baseline pipeline | Two-Band / Two-Date | 0.946 | 0.863 | 0.680 |
| FREO conservative | Two-Band / Two-Date | 0.950 | 0.830 | 0.654 |

This is the safest headline because both rows are straightforward branch comparisons from archived public-safe validation summaries.

## Confidence-band audit table

`results/confidence_band_audit.csv` adds confidence-band diagnostics computed from archived validation rasters in the private workspace.

Columns:

- `acc_r2`: R2 from the linear accuracy relation between estimated depth and multibeam depth.
- `acc_slope`: slope of estimated depth against multibeam depth.
- `bias_m`: mean estimated-minus-reference error.
- `rmse_m`: root mean squared error.
- `mae_m`: mean absolute error.
- `mean_half_width_pct`: average half-width of the 5th-95th percentile residual envelope, expressed as a percent of depth.
- `release_role`: whether the row is part of the public headline or an experimental archived branch.

## Experimental branches

The aggressive FREO branches are kept in the audit table because they are technically informative:

| Branch | Best configuration | R2 | RMSE (m) | Mean half-width (%) |
| --- | --- | ---: | ---: | ---: |
| FREO aggressive linear | Two-Band / Two-Date | 0.958 | 0.760 | 6.42 |
| FREO aggressive poly2 | Two-Band / Two-Date poly2 | 0.966 | 0.688 | 5.97 |

These are deliberately not the README headline. They should be treated as experimental archived results because the original aggressive script mixes linear and polynomial export steps in a way that deserves a dedicated rerun before making strong public claims.

## Best way to talk about the results

Use this wording:

> The conservative public branch improves the archived baseline summary. Additional aggressive FREO experiments show stronger archived scores, but I keep them clearly labelled as experimental pending a dedicated reproducibility pass.

Avoid saying:

> The aggressive branch is the final best model.

The cautious wording is stronger because it shows technical judgment and preserves credibility.
