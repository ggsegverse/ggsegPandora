#' Pandora Xtract white-matter bundle atlas
#'
#' The 42 Xtract bundles of the Pandora white-matter atlas collection
#' (19 bilateral pairs and 4 commissural bundles). Each bundle's population
#' probability map, thresholded at a quarter of its own peak, is reduced to a
#' principal-curve centerline, drawn as a 3D tube for [ggseg3d::ggseg3d()] and
#' as a 2D projection over an anatomical silhouette. Pandora publishes no
#' colours; left and right of a bundle share one here.
#'
#' The whole method draws every bundle in three views. For less crowded
#' panels, the same bundles are split into three families, each with its own
#' views and the same colours: [pandora_xtract_association()],
#' [pandora_xtract_projection()] and [pandora_xtract_limbic()].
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

#' Pandora Xtract association bundles
#'
#' The 20 association bundles of [pandora_xtract()], left and right: arcuate
#' (`af`), frontal aslant (`fa`), inferior fronto-occipital (`ifo`), inferior
#' longitudinal (`ilf`), middle longitudinal (`mdlf`), superior longitudinal
#' I-III (`slf1`, `slf2`, `slf3`), uncinate (`uf`) and vertical occipital
#' (`vof`). Colours match [pandora_xtract()].
#'
#' The Pandora atlases are distributed under a Creative Commons Attribution 4.0
#' International licence (CC BY 4.0).
#'
#' @inherit pandora_xtract references return
#' @family ggseg_atlases
#' @family tract_atlases
#' @export
#' @examples
#' plot(pandora_xtract_association())
pandora_xtract_association <- function() .pandora_xtract_association

#' Pandora Xtract projection bundles
#'
#' The 10 projection bundles of [pandora_xtract()], left and right: acoustic
#' radiation (`ar`), anterior thalamic radiation (`atr`), corticospinal tract
#' (`cst`), optic radiation (`or`) and superior thalamic radiation (`str`).
#' Colours match [pandora_xtract()].
#'
#' The Pandora atlases are distributed under a Creative Commons Attribution 4.0
#' International licence (CC BY 4.0).
#'
#' @inherit pandora_xtract references return
#' @family ggseg_atlases
#' @family tract_atlases
#' @export
#' @examples
#' plot(pandora_xtract_projection())
pandora_xtract_projection <- function() .pandora_xtract_projection

#' Pandora Xtract limbic and commissural bundles
#'
#' The 12 limbic and commissural bundles of [pandora_xtract()]: the
#' cingulum dorsal, peri-genual and temporal parts (`cbd`, `cbp`, `cbt`) and
#' fornix (`fx`) left and right, with the anterior commissure (`ac`), forceps
#' major and minor (`fma`, `fmi`) and middle cerebellar peduncle (`mcp`).
#' Colours match [pandora_xtract()].
#'
#' The Pandora atlases are distributed under a Creative Commons Attribution 4.0
#' International licence (CC BY 4.0).
#'
#' @inherit pandora_xtract references return
#' @family ggseg_atlases
#' @family tract_atlases
#' @export
#' @examples
#' plot(pandora_xtract_limbic())
pandora_xtract_limbic <- function() .pandora_xtract_limbic
