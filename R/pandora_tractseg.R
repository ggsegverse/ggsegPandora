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
#' The whole method draws every bundle in three views. For less crowded
#' panels, the same bundles are split into four families, each with its own
#' views and the same colours: [pandora_tractseg_association()],
#' [pandora_tractseg_thalamic()], [pandora_tractseg_striatal()] and
#' [pandora_tractseg_commissural()].
#'
#' The Pandora atlases are distributed under a Creative Commons Attribution 4.0
#' International licence (CC BY 4.0).
#'
#' @inherit pandora_xtract references return
#' @family ggseg_atlases
#' @family tract_atlases
#' @export
#' @examples
#' pandora_tractseg()
#' plot(pandora_tractseg())
pandora_tractseg <- function() .pandora_tractseg

#' Pandora TractSeg association bundles
#'
#' The 20 association bundles of [pandora_tractseg()], left and right: arcuate
#' (`af`), cingulum (`cg`), fornix (`fx`), inferior fronto-occipital (`ifo`),
#' inferior longitudinal (`ilf`), middle longitudinal (`mlf`), superior
#' longitudinal I-III (`slf_i`, `slf_ii`, `slf_iii`) and uncinate (`uf`).
#' Colours match [pandora_tractseg()].
#'
#' The Pandora atlases are distributed under a Creative Commons Attribution 4.0
#' International licence (CC BY 4.0).
#'
#' @inherit pandora_xtract references return
#' @family ggseg_atlases
#' @family tract_atlases
#' @export
#' @examples
#' plot(pandora_tractseg_association())
pandora_tractseg_association <- function() .pandora_tractseg_association

#' Pandora TractSeg thalamic projection bundles
#'
#' The 18 thalamic projection bundles of [pandora_tractseg()], left and right:
#' anterior and superior thalamic radiation (`atr`, `str`), optic radiation
#' (`or`) and the thalamo-cortical bundles to the occipital, parietal,
#' postcentral, precentral, prefrontal and premotor cortex (`t_occ`, `t_par`,
#' `t_postc`, `t_prec`, `t_pref`, `t_prem`). Colours match
#' [pandora_tractseg()].
#'
#' The Pandora atlases are distributed under a Creative Commons Attribution 4.0
#' International licence (CC BY 4.0).
#'
#' @inherit pandora_xtract references return
#' @family ggseg_atlases
#' @family tract_atlases
#' @export
#' @examples
#' plot(pandora_tractseg_thalamic())
pandora_tractseg_thalamic <- function() .pandora_tractseg_thalamic

#' Pandora TractSeg striatal and pontine projection bundles
#'
#' The 20 striatal and pontine projection bundles of [pandora_tractseg()],
#' left and right: corticospinal (`cst`), fronto-pontine (`fpt`),
#' parieto-occipital pontine (`popt`) and the striato-cortical bundles to the
#' fronto-orbital, occipital, parietal, postcentral, precentral, prefrontal
#' and premotor cortex (`st_fo`, `st_occ`, `st_par`, `st_postc`, `st_prec`,
#' `st_pref`, `st_prem`). Colours match [pandora_tractseg()].
#'
#' The Pandora atlases are distributed under a Creative Commons Attribution 4.0
#' International licence (CC BY 4.0).
#'
#' @inherit pandora_xtract references return
#' @family ggseg_atlases
#' @family tract_atlases
#' @export
#' @examples
#' plot(pandora_tractseg_striatal())
pandora_tractseg_striatal <- function() .pandora_tractseg_striatal

#' Pandora TractSeg commissural and cerebellar bundles
#'
#' The 13 commissural and cerebellar bundles of [pandora_tractseg()]: anterior
#' commissure (`ca`), the seven callosal segments (`cc_1` to `cc_7`), middle
#' cerebellar peduncle (`mcp`) and the inferior and superior cerebellar
#' peduncles left and right (`icp`, `scp`). Colours match
#' [pandora_tractseg()].
#'
#' The Pandora atlases are distributed under a Creative Commons Attribution 4.0
#' International licence (CC BY 4.0).
#'
#' @inherit pandora_xtract references return
#' @family ggseg_atlases
#' @family tract_atlases
#' @export
#' @examples
#' plot(pandora_tractseg_commissural())
pandora_tractseg_commissural <- function() .pandora_tractseg_commissural
