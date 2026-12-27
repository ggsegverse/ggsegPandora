#' Pandora Xtract white-matter bundle atlas
#'
#' The 42 Xtract bundles of the Pandora white-matter atlas collection
#' (19 bilateral pairs and 4 commissural bundles). Each bundle's population
#' probability map, thresholded at a quarter of its own peak, is reduced to a
#' principal-curve centerline, drawn as a 3D tube for [ggseg3d::ggseg3d()] and
#' as a 2D projection over an anatomical silhouette. Pandora publishes no
#' colours; left and right of a bundle share one here.
#'
#' The Pandora atlases are distributed under a Creative Commons Attribution 4.0
#' International licence (CC BY 4.0).
#'
#' @family ggseg_atlases
#' @family tract_atlases
#'
#' @references Hansen CB, Yang Q, Lyu I, Rheault F, Kerley C, Chandio BQ,
#'   Fadnavis S, Williams O, Shafer AT, Resnick SM, Zald DH, Cutting LE,
#'   Taylor WD, Boyd B, Garyfallidis E, Anderson AW, Descoteaux M,
#'   Landman BA, Schilling KG (2021). Pandora: 4-D white matter bundle
#'   population-based atlases derived from diffusion MRI fiber tractography.
#'   *Neuroinformatics*, 19:447-460. \doi{10.1007/s12021-020-09497-1}
#'
#' @return A [ggseg.formats::ggseg_atlas] object (tract).
#' @export
#' @examples
#' pandora_xtract()
#' plot(pandora_xtract())
pandora_xtract <- function() .pandora_xtract

#' Pandora TractSeg white-matter bundle atlas
#'
#' The TractSeg bundles of the Pandora white-matter atlas collection: 71 of
#' the 72 published (31 bilateral pairs and 9 commissural bundles). The `CC`
#' aggregate is left out, as it is the union of the seven callosal segments
#' `cc_1` to `cc_7`. Each bundle's population probability map, thresholded at a
#' quarter of its own peak, is reduced to a principal-curve centerline, drawn
#' as a 3D tube for [ggseg3d::ggseg3d()] and as a 2D projection over an
#' anatomical silhouette. Pandora publishes no colours; left and right of a
#' bundle share one here.
#'
#' The Pandora atlases are distributed under a Creative Commons Attribution 4.0
#' International licence (CC BY 4.0).
#'
#' @inherit pandora_xtract references
#' @family ggseg_atlases
#' @family tract_atlases
#'
#' @return A [ggseg.formats::ggseg_atlas] object (tract).
#' @export
#' @examples
#' pandora_tractseg()
#' plot(pandora_tractseg())
pandora_tractseg <- function() .pandora_tractseg
