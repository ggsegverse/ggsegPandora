# Pandora Xtract white-matter bundle atlas

The 42 Xtract bundles of the Pandora white-matter atlas collection (19
bilateral pairs and 4 commissural bundles). Each bundle's population
probability map, thresholded at a quarter of its own peak, is reduced to
a principal-curve centerline, drawn as a 3D tube for
[`ggseg3d::ggseg3d()`](https://ggsegverse.github.io/ggseg3d/reference/ggseg3d.html)
and as a 2D projection over an anatomical silhouette. Pandora publishes
no colours; left and right of a bundle share one here.

## Usage

``` r
pandora_xtract()
```

## Value

A
[ggseg.formats::ggseg_atlas](https://ggsegverse.github.io/ggseg.formats/reference/ggseg_atlas.html)
object (tract).

## Details

The whole method draws every bundle in three views. For less crowded
panels, the same bundles are split into three families, each with its
own views and the same colours:
[`pandora_xtract_association()`](https://ggsegverse.github.io/ggsegPandora/reference/pandora_xtract_association.md),
[`pandora_xtract_projection()`](https://ggsegverse.github.io/ggsegPandora/reference/pandora_xtract_projection.md)
and
[`pandora_xtract_limbic()`](https://ggsegverse.github.io/ggsegPandora/reference/pandora_xtract_limbic.md).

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
[`pandora_tractseg()`](https://ggsegverse.github.io/ggsegPandora/reference/pandora_tractseg.md),
[`pandora_tractseg_association()`](https://ggsegverse.github.io/ggsegPandora/reference/pandora_tractseg_association.md),
[`pandora_tractseg_commissural()`](https://ggsegverse.github.io/ggsegPandora/reference/pandora_tractseg_commissural.md),
[`pandora_tractseg_striatal()`](https://ggsegverse.github.io/ggsegPandora/reference/pandora_tractseg_striatal.md),
[`pandora_tractseg_thalamic()`](https://ggsegverse.github.io/ggsegPandora/reference/pandora_tractseg_thalamic.md),
[`pandora_xtract_association()`](https://ggsegverse.github.io/ggsegPandora/reference/pandora_xtract_association.md),
[`pandora_xtract_limbic()`](https://ggsegverse.github.io/ggsegPandora/reference/pandora_xtract_limbic.md),
[`pandora_xtract_projection()`](https://ggsegverse.github.io/ggsegPandora/reference/pandora_xtract_projection.md)

Other tract_atlases:
[`pandora_tractseg()`](https://ggsegverse.github.io/ggsegPandora/reference/pandora_tractseg.md),
[`pandora_tractseg_association()`](https://ggsegverse.github.io/ggsegPandora/reference/pandora_tractseg_association.md),
[`pandora_tractseg_commissural()`](https://ggsegverse.github.io/ggsegPandora/reference/pandora_tractseg_commissural.md),
[`pandora_tractseg_striatal()`](https://ggsegverse.github.io/ggsegPandora/reference/pandora_tractseg_striatal.md),
[`pandora_tractseg_thalamic()`](https://ggsegverse.github.io/ggsegPandora/reference/pandora_tractseg_thalamic.md),
[`pandora_xtract_association()`](https://ggsegverse.github.io/ggsegPandora/reference/pandora_xtract_association.md),
[`pandora_xtract_limbic()`](https://ggsegverse.github.io/ggsegPandora/reference/pandora_xtract_limbic.md),
[`pandora_xtract_projection()`](https://ggsegverse.github.io/ggsegPandora/reference/pandora_xtract_projection.md)

## Examples

``` r
pandora_xtract()
#> 
#> ── pandora_xtract ggseg atlas ──────────────────────────────────────────────────
#> Type: tract
#> Regions: 23
#> Hemispheres: midline, left, right
#> Views: axial_2, coronal_2, sagittal_midline
#> Palette: ✔
#> Rendering: ✔ ggseg
#> ✔ ggseg3d (centerlines)
#> ────────────────────────────────────────────────────────────────────────────────
#>       hemi region  label                         display
#> 1  midline     ac     ac             Anterior Commissure
#> 2     left     af  lh_af              Arcuate Fasciculus
#> 3    right     af  rh_af              Arcuate Fasciculus
#> 4     left     ar  lh_ar              Acoustic Radiation
#> 5    right     ar  rh_ar              Acoustic Radiation
#> 6     left    atr lh_atr     Anterior Thalamic Radiation
#> 7    right    atr rh_atr     Anterior Thalamic Radiation
#> 8     left    cbd lh_cbd          Cingulum Bundle Dorsal
#> 9    right    cbd rh_cbd          Cingulum Bundle Dorsal
#> 10    left    cbp lh_cbp Cingulum Bundle Parahippocampal
#> ... with 32 more rows
plot(pandora_xtract())
```
