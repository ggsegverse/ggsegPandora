# Pandora TractSeg white-matter bundle atlas

The TractSeg bundles of the Pandora white-matter atlas collection: 71 of
the 72 published (31 bilateral pairs and 9 commissural bundles). The
`CC` aggregate is left out, as it is the union of the seven callosal
segments `cc_1` to `cc_7`. Each bundle's population probability map,
thresholded at a quarter of its own peak, is reduced to a
principal-curve centerline, drawn as a 3D tube for
[`ggseg3d::ggseg3d()`](https://ggsegverse.github.io/ggseg3d/reference/ggseg3d.html)
and as a 2D projection over an anatomical silhouette. Pandora publishes
no colours; left and right of a bundle share one here.

## Usage

``` r
pandora_tractseg()
```

## Value

A
[ggseg.formats::ggseg_atlas](https://ggsegverse.github.io/ggseg.formats/reference/ggseg_atlas.html)
object (tract).

## Details

The whole method draws every bundle in three views. For less crowded
panels, the same bundles are split into four families, each with its own
views and the same colours:
[`pandora_tractseg_association()`](https://ggsegverse.github.io/ggsegPandora/reference/pandora_tractseg_association.md),
[`pandora_tractseg_thalamic()`](https://ggsegverse.github.io/ggsegPandora/reference/pandora_tractseg_thalamic.md),
[`pandora_tractseg_striatal()`](https://ggsegverse.github.io/ggsegPandora/reference/pandora_tractseg_striatal.md)
and
[`pandora_tractseg_commissural()`](https://ggsegverse.github.io/ggsegPandora/reference/pandora_tractseg_commissural.md).

The Pandora atlases are distributed under a Creative Commons Attribution
4.0 International licence (CC BY 4.0).

## References

Hansen CB, Yang Q, Lyu I, Rheault F, Kerley C, Chandio BQ, Fadnavis S,
Williams O, Shafer AT, Resnick SM, Zald DH, Cutting LE, Taylor WD, Boyd
B, Garyfallidis E, Anderson AW, Descoteaux M, Landman BA, Schilling KG
(2021). Pandora: 4-D white matter bundle population-based atlases
derived from diffusion MRI fiber tractography. *Neuroinformatics*,
19:447-460.
[doi:10.1007/s12021-020-09497-1](https://doi.org/10.1007/s12021-020-09497-1)

## See also

Other ggseg_atlases:
[`pandora_tractseg_association()`](https://ggsegverse.github.io/ggsegPandora/reference/pandora_tractseg_association.md),
[`pandora_tractseg_commissural()`](https://ggsegverse.github.io/ggsegPandora/reference/pandora_tractseg_commissural.md),
[`pandora_tractseg_striatal()`](https://ggsegverse.github.io/ggsegPandora/reference/pandora_tractseg_striatal.md),
[`pandora_tractseg_thalamic()`](https://ggsegverse.github.io/ggsegPandora/reference/pandora_tractseg_thalamic.md),
[`pandora_xtract()`](https://ggsegverse.github.io/ggsegPandora/reference/pandora_xtract.md),
[`pandora_xtract_association()`](https://ggsegverse.github.io/ggsegPandora/reference/pandora_xtract_association.md),
[`pandora_xtract_limbic()`](https://ggsegverse.github.io/ggsegPandora/reference/pandora_xtract_limbic.md),
[`pandora_xtract_projection()`](https://ggsegverse.github.io/ggsegPandora/reference/pandora_xtract_projection.md)

Other tract_atlases:
[`pandora_tractseg_association()`](https://ggsegverse.github.io/ggsegPandora/reference/pandora_tractseg_association.md),
[`pandora_tractseg_commissural()`](https://ggsegverse.github.io/ggsegPandora/reference/pandora_tractseg_commissural.md),
[`pandora_tractseg_striatal()`](https://ggsegverse.github.io/ggsegPandora/reference/pandora_tractseg_striatal.md),
[`pandora_tractseg_thalamic()`](https://ggsegverse.github.io/ggsegPandora/reference/pandora_tractseg_thalamic.md),
[`pandora_xtract()`](https://ggsegverse.github.io/ggsegPandora/reference/pandora_xtract.md),
[`pandora_xtract_association()`](https://ggsegverse.github.io/ggsegPandora/reference/pandora_xtract_association.md),
[`pandora_xtract_limbic()`](https://ggsegverse.github.io/ggsegPandora/reference/pandora_xtract_limbic.md),
[`pandora_xtract_projection()`](https://ggsegverse.github.io/ggsegPandora/reference/pandora_xtract_projection.md)

## Examples

``` r
pandora_tractseg()
#> 
#> ── pandora_tractseg ggseg atlas ────────────────────────────────────────────────
#> Type: tract
#> Regions: 40
#> Hemispheres: left, right, midline
#> Views: axial_2, coronal_2, sagittal_midline
#> Palette: ✔
#> Rendering: ✔ ggseg
#> ✔ ggseg3d (centerlines)
#> ────────────────────────────────────────────────────────────────────────────────
#>       hemi region  label                                   display
#> 1     left     af  lh_af                          Arcuate fascicle
#> 2    right     af  rh_af                          Arcuate fascicle
#> 3     left    atr lh_atr               Anterior Thalamic Radiation
#> 4    right    atr rh_atr               Anterior Thalamic Radiation
#> 5  midline     ca     ca                       Commissure Anterior
#> 6  midline   cc 1   cc_1                                   Rostrum
#> 7  midline   cc 2   cc_2                                      Genu
#> 8  midline   cc 3   cc_3                   Rostral body (Premotor)
#> 9  midline   cc 4   cc_4          Anterior midbody (Primary Motor)
#> 10 midline   cc 5   cc_5 Posterior midbody (Primary Somatosensory)
#> ... with 61 more rows
plot(pandora_tractseg())
```
