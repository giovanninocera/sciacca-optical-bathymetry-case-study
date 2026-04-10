# FREO mask-and-fill utilities.
#
# This file contains a cleaned version of the archived raster replacement logic.
# It supports a conservative mode (replace only strongest extrema) and an
# aggressive mode (replace any focal-extrema target).

mask_fill <- function(
  input_path,
  band_selection = c(2, 3, 4),
  operations = c('maxcount', 'mincount'),
  window_size = 3,
  mode = c('aggr', 'cons'),
  max_iter = 50,
  mask_dir = 'mask',
  output_dir = 'out'
) {
  if (!requireNamespace('terra', quietly = TRUE)) {
    stop("Package 'terra' is required.")
  }

  stopifnot(window_size %% 2 == 1)
  stopifnot(all(mode %in% c('cons', 'aggr')))

  if (!dir.exists(output_dir)) {
    dir.create(output_dir, recursive = TRUE)
  }

  base_name <- sub('\\.tif$', '', basename(input_path))
  raster_original <- terra::rast(input_path)

  kernel <- matrix(1, window_size, window_size)
  kernel[(window_size + 1) / 2, (window_size + 1) / 2] <- 0

  output_paths <- character(0)

  for (band in band_selection) {
    layer <- raster_original[[band]]
    layer_name <- if (is.character(band)) band else names(raster_original)[band]

    cond_any <- NULL
    cond_cons <- NULL
    n_valid_masks <- 0L

    for (operation in operations) {
      mask_file <- file.path(mask_dir, paste0(base_name, '_', layer_name, '_', operation, '.tif'))
      if (!file.exists(mask_file)) {
        next
      }

      raster_mask <- terra::rast(mask_file)
      any_i <- (!is.na(raster_mask)) & (raster_mask != 0)
      cons_i <- (!is.na(raster_mask)) & (raster_mask == 9)

      cond_any <- if (is.null(cond_any)) any_i else (cond_any | any_i)
      cond_cons <- if (is.null(cond_cons)) cons_i else (cond_cons | cons_i)
      n_valid_masks <- n_valid_masks + 1L
    }

    if (n_valid_masks == 0L) {
      for (m in mode) {
        output_path <- file.path(output_dir, paste0(base_name, '_', layer_name, '_', m, '.tif'))
        terra::writeRaster(layer, output_path, overwrite = TRUE)
        output_paths <- c(output_paths, output_path)
      }
      next
    }

    original_na_mask <- is.na(layer)
    target_any <- cond_any & !original_na_mask
    target_cons <- cond_cons & !original_na_mask

    fill_one_mode <- function(target_mask, mode_label) {
      filled <- terra::ifel(target_mask, NA, layer)
      target_values <- terra::values(target_mask)
      previous_na <- sum(is.na(terra::values(filled)) & target_values, na.rm = TRUE)

      if (is.na(previous_na) || previous_na == 0L) {
        output_path <- file.path(output_dir, paste0(base_name, '_', layer_name, '_', mode_label, '.tif'))
        terra::writeRaster(filled, output_path, overwrite = TRUE)
        return(output_path)
      }

      iteration <- 0L
      repeat {
        iteration <- iteration + 1L

        neighbor_mean <- terra::focal(filled, w = kernel, fun = mean, na.rm = TRUE)
        neighbor_values <- terra::values(neighbor_mean)
        filled_values <- terra::values(filled)

        can_fill <- is.na(filled_values) & target_values & !is.na(neighbor_values)
        if (any(can_fill, na.rm = TRUE)) {
          filled_values[can_fill] <- neighbor_values[can_fill]
          terra::values(filled) <- filled_values
        }

        current_na <- sum(is.na(filled_values) & target_values, na.rm = TRUE)
        if (current_na == 0L || current_na >= previous_na || iteration >= max_iter) {
          break
        }
        previous_na <- current_na
      }

      output_path <- file.path(output_dir, paste0(base_name, '_', layer_name, '_', mode_label, '.tif'))
      terra::writeRaster(filled, output_path, overwrite = TRUE)
      output_path
    }

    if ('aggr' %in% mode) {
      output_paths <- c(output_paths, fill_one_mode(target_any, 'aggr'))
    }
    if ('cons' %in% mode) {
      output_paths <- c(output_paths, fill_one_mode(target_cons, 'cons'))
    }
  }

  invisible(output_paths)
}
