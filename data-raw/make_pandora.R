# Build the Pandora white-matter tract atlases (Xtract and TractSeg)
#
# Source: MASILab/Pandora-WhiteMatterAtlas (CC BY 4.0), pinned to one commit.
# Hansen CB, et al. (2021). Pandora: 4-D white matter bundle population-based
# atlases derived from diffusion MRI fiber tractography. Neuroinformatics
# 19:447-460. <doi:10.1007/s12021-020-09497-1>
#
# Each method ships a 4D stack of population probability maps on the
# MNI152NLin2009cAsym 1 mm grid, with GMParc/aparc+aseg.nii.gz on the same
# grid, so no registration is needed. Bundles overlap heavily (TractSeg: 89%
# of voxels belong to more than one bundle), so each is thresholded against its
# own peak and reduced to a centerline on its own rather than collapsed to a
# label volume first.
#
# Run with: Rscript data-raw/make_pandora.R

suppressPackageStartupMessages({
  library(dplyr)
  library(ggseg.formats)
  library(ggseg.extra) # nolint: object_usage_linter. data-raw-only dependency.
})
# nolint start: object_usage_linter. ggseg.extra is a data-raw-only dependency.

progressr::handlers("cli")
progressr::handlers(global = TRUE)

data_raw <- here::here("data-raw")
source_dir <- file.path(data_raw, "source")
meta_dir <- file.path(data_raw, "metadata")

source_sha <- "2caf44296666c13aa5c4d7d1c88d14fe553d9553"
source_date <- "2020-11-18"
source_base <- paste0(
  "https://raw.githubusercontent.com/MASILab/Pandora-WhiteMatterAtlas/",
  source_sha,
  "/"
)
manifest_file <- file.path(source_dir, "manifest.tsv")
manifest <- read.delim(manifest_file, stringsAsFactors = FALSE)
stopifnot(identical(unique(manifest$commit), source_sha))

fetch_source <- function(remote, sha256) {
  local <- file.path(source_dir, basename(remote))
  if (!file.exists(local)) {
    cli::cli_alert_info("Downloading {.path {remote}}")
    utils::download.file(
      paste0(source_base, remote),
      local,
      mode = "wb",
      quiet = TRUE
    )
  }
  got <- digest::digest(local, algo = "sha256", file = TRUE)
  if (!identical(got, sha256)) {
    cli::cli_abort(c(
      "Checksum mismatch for {.path {local}}.",
      "x" = "Expected {sha256}, got {got}."
    ))
  }
  local
}
paths <- mapply(fetch_source, manifest$path, manifest$sha256)
names(paths) <- basename(manifest$path)

# Pandora publishes no colours. The committed LUTs carry palettes from
# lut_generate_colors(), with the two hemispheres of a bundle sharing a hue.
make_lut <- function(method) {
  info <- read.csv(paths[[paste0(method, "_info.csv")]], check.names = FALSE)
  code <- info$`File Name`
  hemi <- case_when(
    grepl("_(l|left)$", code) ~ "left",
    grepl("_(r|right)$", code) ~ "right",
    TRUE ~ "midline"
  )
  stem <- tolower(sub("_(l|left|r|right)$", "", code))
  prefix <- c(left = "lh_", right = "rh_", midline = "")[hemi]
  lut <- data.frame(
    idx = info$ID + 1L,
    label = paste0(unname(prefix), stem),
    display = sub(
      "Fascile",
      "Fasciculus",
      trimws(sub("\\s+(left|right)$", "", info$`Bundle Name`)),
      fixed = TRUE
    ),
    hemi = hemi,
    R = 0L,
    G = 0L,
    B = 0L,
    A = 0L
  )
  cols <- lut_generate_colors(lut)
  lut$R <- cols$R
  lut$G <- cols$G
  lut$B <- cols$B
  lut |>
    rename(id = "idx") |>
    select(all_of(c("id", "label", "display", "hemi", "R", "G", "B")))
}

read_pandora_lut <- function(method) {
  lut_file <- file.path(
    meta_dir,
    paste0("pandora_", tolower(method), "_lut.tsv")
  )
  if (!file.exists(lut_file)) {
    write.table(
      make_lut(method),
      lut_file,
      sep = "\t",
      quote = FALSE,
      row.names = FALSE
    )
  }
  lut <- read.delim(lut_file, stringsAsFactors = FALSE)
  stopifnot(
    !anyDuplicated(lut$label),
    all(lut$hemi %in% c("left", "right", "midline"))
  )
  lut
}

# Nine default views give nine tiny panels. Greedy cover seeded with the
# busiest view of each orientation, then whichever adds most missing bundles.
keep_covering_views <- function(atlas) {
  polygons <- atlas_polygons(atlas)
  views <- atlas_views(atlas)
  drawn_in <- lapply(stats::setNames(views, views), function(v) {
    unique(polygons$label[vapply(
      polygons$geometry,
      function(g) v %in% g$view,
      logical(1)
    )])
  })
  drawn_in <- lapply(drawn_in, intersect, atlas_labels(atlas))
  cli::cli_alert_info(
    "Bundles per view: {paste(names(drawn_in), lengths(drawn_in),
     sep = '=', collapse = ', ')}"
  )
  orientation <- sub("_.*$", "", views)
  keep <- vapply(
    split(views, orientation),
    function(v) v[which.max(lengths(drawn_in[v]))],
    character(1)
  )
  missing <- setdiff(atlas_labels(atlas), unlist(drawn_in[keep]))
  while (length(missing)) {
    gain <- vapply(drawn_in, function(x) length(intersect(x, missing)), 1L)
    best <- names(which.max(gain))
    keep <- c(keep, best)
    missing <- setdiff(missing, drawn_in[[best]])
  }
  cli::cli_alert_info("Keeping views: {.val {keep}}")
  atlas_view_keep(atlas, keep)
}

build_pandora <- function(method, exclude_idx = NULL) {
  atlas_name <- paste0("pandora_", tolower(method))
  cli::cli_h1("Building {.val {atlas_name}}")
  lut <- read_pandora_lut(method)

  atlas <- create_tract_from_volume(
    input_volume = paths[[paste0(method, ".nii.gz")]],
    input_lut = data.frame(
      idx = lut$id,
      label = lut$label,
      R = lut$R,
      G = lut$G,
      B = lut$B,
      A = 0L
    ),
    input_aseg = paths[["aparc+aseg.nii.gz"]],
    exclude_idx = exclude_idx,
    prob_threshold = 0.25,
    atlas_name = atlas_name,
    output_dir = data_raw,
    skip_existing = TRUE,
    cleanup = FALSE
  )
  stopifnot(is_tract_atlas(atlas))

  # The builder derives display and hemi from the label; the source names
  # and hemisphere codes are authoritative.
  core <- atlas_core(atlas) |>
    select(-any_of(c("display", "hemi"))) |>
    left_join(lut[c("label", "display", "hemi")], by = "label") |>
    select(all_of(c("hemi", "region", "label", "display")))
  atlas <- set_atlas_core(atlas, core)
  atlas <- keep_covering_views(atlas)

  # Same recipe as ggsegJHU: specks off, simplify, close the tubes, low-pass
  # the cortex ribbon, then keep each tract where it shows most.
  atlas <- atlas |>
    atlas_prune_small(min_area = 20, scope = "piece", exclude = context()) |>
    atlas_simplify(keep = 0.4, pattern = context()) |>
    atlas_simplify(keep = 0.2, exclude = context()) |>
    atlas_smooth(smoothness = 0.8, method = "close", exclude = context()) |>
    atlas_smooth(smoothness = 0.6, method = "ksmooth", pattern = context()) |>
    atlas_prune_weak(threshold = 0.3)

  expected <- lut$label[!lut$id %in% exclude_idx]
  missing <- setdiff(expected, atlas_labels(atlas))
  cli::cli_alert_success(
    "{atlas_name}: {length(atlas_labels(atlas))} of {length(expected)} bundles,
     {nrow(atlas_centerlines(atlas))} centerlines,
     undrawn: {length(atlas_undrawn(atlas))}"
  )
  if (length(missing)) {
    cli::cli_warn("Bundles without a centerline: {.val {missing}}")
  }
  print(atlas)
  saveRDS(atlas, file.path(data_raw, paste0(atlas_name, "_final.rds")))
  atlas
}

pandora_xtract <- build_pandora("Xtract")
# TractSeg's `CC` is the whole corpus callosum, already covered by CC_1..CC_7.
pandora_tractseg <- build_pandora("TractSeg", exclude_idx = 13L)

.pandora_xtract <- pandora_xtract
.pandora_tractseg <- pandora_tractseg
usethis::use_data(
  .pandora_xtract,
  .pandora_tractseg,
  internal = TRUE,
  overwrite = TRUE,
  compress = "xz"
)
# nolint end
