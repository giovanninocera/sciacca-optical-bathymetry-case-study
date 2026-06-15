# Stage public-safe assets from the sibling archived workspace.
#
# Run this script from the repository root:
#   source("scripts/stage_public_assets.R")

repo_root <- normalizePath('.', winslash = '/', mustWork = TRUE)
archive_root <- normalizePath(file.path(repo_root, '..', 'SCIACCA'), winslash = '/', mustWork = TRUE)

figures_dir <- file.path(repo_root, 'figures')
results_dir <- file.path(repo_root, 'results')

dir.create(figures_dir, showWarnings = FALSE, recursive = TRUE)
dir.create(results_dir, showWarnings = FALSE, recursive = TRUE)

file.copy(
  from = file.path(archive_root, 'img', 'combined_8_axes_with_legend.png'),
  to = file.path(figures_dir, 'reflectance_vs_multibeam.png'),
  overwrite = TRUE
)

file.copy(
  from = file.path(archive_root, 'img_final', 'base', 'combined_unified_with_legend.png'),
  to = file.path(figures_dir, 'validation_baseline.png'),
  overwrite = TRUE
)

file.copy(
  from = file.path(archive_root, 'img_final', 'cons', 'combined_unified_with_legend.png'),
  to = file.path(figures_dir, 'validation_freo_conservative.png'),
  overwrite = TRUE
)

baseline <- utils::read.csv(
  file.path(archive_root, 'DATA', 'best4', 'val_metrics.csv'),
  check.names = FALSE
)

conservative <- utils::read.csv(
  file.path(archive_root, 'DATA', 'freo', 'best4_cons', 'val_metrics_mw.csv'),
  check.names = FALSE
)

names(baseline) <- c('configuration', 'R2', 'RMSE_m', 'MAE_m')
names(conservative) <- c('configuration', 'R2', 'RMSE_m', 'MAE_m')

utils::write.csv(
  baseline,
  file.path(results_dir, 'baseline_metrics.csv'),
  row.names = FALSE
)

utils::write.csv(
  conservative,
  file.path(results_dir, 'freo_conservative_metrics.csv'),
  row.names = FALSE
)

audited_summary <- data.frame(
  variant = c('Baseline pipeline', 'FREO conservative'),
  best_configuration = c('Two-Band | Two-Date', 'Two-Band | Two-Date'),
  R2 = c(0.946354244302157, 0.950398638558793),
  RMSE_m = c(0.863305426897894, 0.830125176789208),
  MAE_m = c(0.680402156591415, 0.65444434397459),
  notes = c(
    'Audited from archived baseline export',
    'Audited from archived conservative export'
  )
)

utils::write.csv(
  audited_summary,
  file.path(results_dir, 'audited_summary.csv'),
  row.names = FALSE
)

message('Public-safe assets staged successfully.')
