# FREO mask generation based on focal minima and maxima.
#
# This is a cleaned, stand-alone version of the most distinctive raster logic
# from the archived workflow. It counts how often a pixel behaves as the local
# minimum or maximum across all placements of a moving window.

moving_window_extrema <- function(
  input_path,
  band_selection = c(2, 3, 4),
  window_size = 3,
  operations = c('min', 'max'),
  output_dir = '.'
) {
  if (!requireNamespace('terra', quietly = TRUE)) {
    stop("Package 'terra' is required.")
  }

  stopifnot(window_size %% 2 == 1)
  if (!dir.exists(output_dir)) {
    dir.create(output_dir, recursive = TRUE)
  }

  base_name <- sub('\\.tif$', '', basename(input_path))
  r_input <- terra::rast(input_path)
  radius <- window_size %/% 2
  kernel <- matrix(1, window_size, window_size)

  shift_matrix <- function(x, dy, dx) {
    nr <- nrow(x)
    nc <- ncol(x)
    out <- matrix(NA_real_, nr, nc)

    r_src <- max(1, 1 - dy):min(nr, nr - dy)
    c_src <- max(1, 1 - dx):min(nc, nc - dx)
    r_dst <- r_src + dy
    c_dst <- c_src + dx

    out[r_dst, c_dst] <- x[r_src, c_src]
    out
  }

  process_layer <- function(layer, operation) {
    layer_matrix <- terra::as.matrix(layer, wide = TRUE)
    nr <- nrow(layer_matrix)
    nc <- ncol(layer_matrix)

    focal_extrema <- if (operation == 'min') {
      terra::focal(layer, w = kernel, fun = min, na.rm = TRUE)
    } else {
      terra::focal(layer, w = kernel, fun = max, na.rm = TRUE)
    }

    extrema_matrix <- terra::as.matrix(focal_extrema, wide = TRUE)
    out <- matrix(0L, nr, nc)
    out[is.na(layer_matrix)] <- NA_integer_

    for (dy in -radius:radius) {
      for (dx in -radius:radius) {
        shifted <- shift_matrix(extrema_matrix, dy, dx)
        mask <- !is.na(layer_matrix) & !is.na(shifted) & (layer_matrix == shifted)
        out[mask] <- out[mask] + 1L
      }
    }

    terra::rast(out, extent = terra::ext(layer), crs = terra::crs(layer))
  }

  output_paths <- character(0)

  for (operation in operations) {
    op_label <- ifelse(operation == 'min', 'mincount', 'maxcount')

    for (band in band_selection) {
      layer <- r_input[[band]]
      layer_name <- if (is.character(band)) band else names(r_input)[band]
      output_path <- file.path(
        output_dir,
        paste0(base_name, '_', layer_name, '_', op_label, '.tif')
      )

      result <- process_layer(layer, operation)
      terra::writeRaster(result, output_path, overwrite = TRUE, datatype = 'INT2U')
      output_paths <- c(output_paths, output_path)
    }
  }

  invisible(output_paths)
}
