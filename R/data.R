#' pandora Brain Atlas
#'
#' A brain atlas for the pandora parcellation scheme.
#' Contains 2D polygon geometry for [ggseg::geom_brain()] and 3D vertex
#' indices for [ggseg3d::ggseg3d()].
#'
#' @family ggseg_atlases
#'
#' @references
#' TODO: Add the original publication reference here.
#' Example: Author A et al. (Year). Title. \doi{10.xxxx/xxxxx}
#'
#' @return A [ggseg.formats::ggseg_atlas] object.
#' @export
#' @examples
#' pandora()
pandora <- function() .pandora
