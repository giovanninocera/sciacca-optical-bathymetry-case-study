# Results Notes

The tables in this folder are intentionally compact. Their role is to support the workflow discussion, not to replace the full paper or expose restricted source products.

## Files

| File | Purpose |
| --- | --- |
| `baseline_metrics.csv` | Archived validation summaries for baseline predictor configurations. |
| `freo_conservative_metrics.csv` | Archived validation summaries for the conservative FREO branch. |
| `audited_summary.csv` | Compact best-configuration comparison used in the README. |
| `confidence_band_audit.csv` | Extended archived confidence-band diagnostics, including experimental branches. |

## Best public-safe summary

| Branch | Best configuration | R2 | RMSE (m) | MAE (m) |
| --- | --- | ---: | ---: | ---: |
| Baseline pipeline | Two-Band / Two-Date | 0.946 | 0.863 | 0.680 |
| FREO conservative | Two-Band / Two-Date | 0.950 | 0.830 | 0.654 |

## Interpretation

Use these outputs to answer two questions:

- does the baseline workflow behave credibly?
- does the conservative FREO branch improve the archived validation summary?

The results should be presented as archived public-safe repository summaries. For the full scientific claims, cite the associated Remote Sensing paper.

For branch-level interpretation, see `docs/validation-audit.md`.
