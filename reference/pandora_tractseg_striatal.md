# Pandora TractSeg striatal and pontine projection bundles

The 20 striatal and pontine projection bundles of
[`pandora_tractseg()`](https://ggsegverse.github.io/ggsegPandora/reference/pandora_tractseg.md),
left and right: corticospinal (`cst`), fronto-pontine (`fpt`),
parieto-occipital pontine (`popt`) and the striato-cortical bundles to
the fronto-orbital, occipital, parietal, postcentral, precentral,
prefrontal and premotor cortex (`st_fo`, `st_occ`, `st_par`, `st_postc`,
`st_prec`, `st_pref`, `st_prem`). Colours match
[`pandora_tractseg()`](https://ggsegverse.github.io/ggsegPandora/reference/pandora_tractseg.md).

## Usage

``` r
pandora_tractseg_striatal()
```

## Value

A
[ggseg.formats::ggseg_atlas](https://ggsegverse.github.io/ggseg.formats/reference/ggseg_atlas.html)
object (tract).

## Details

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
[`pandora_tractseg_thalamic()`](https://ggsegverse.github.io/ggsegPandora/reference/pandora_tractseg_thalamic.md),
[`pandora_xtract()`](https://ggsegverse.github.io/ggsegPandora/reference/pandora_xtract.md),
[`pandora_xtract_association()`](https://ggsegverse.github.io/ggsegPandora/reference/pandora_xtract_association.md),
[`pandora_xtract_limbic()`](https://ggsegverse.github.io/ggsegPandora/reference/pandora_xtract_limbic.md),
[`pandora_xtract_projection()`](https://ggsegverse.github.io/ggsegPandora/reference/pandora_xtract_projection.md)

Other tract_atlases:
[`pandora_tractseg()`](https://ggsegverse.github.io/ggsegPandora/reference/pandora_tractseg.md),
[`pandora_tractseg_association()`](https://ggsegverse.github.io/ggsegPandora/reference/pandora_tractseg_association.md),
[`pandora_tractseg_commissural()`](https://ggsegverse.github.io/ggsegPandora/reference/pandora_tractseg_commissural.md),
[`pandora_tractseg_thalamic()`](https://ggsegverse.github.io/ggsegPandora/reference/pandora_tractseg_thalamic.md),
[`pandora_xtract()`](https://ggsegverse.github.io/ggsegPandora/reference/pandora_xtract.md),
[`pandora_xtract_association()`](https://ggsegverse.github.io/ggsegPandora/reference/pandora_xtract_association.md),
[`pandora_xtract_limbic()`](https://ggsegverse.github.io/ggsegPandora/reference/pandora_xtract_limbic.md),
[`pandora_xtract_projection()`](https://ggsegverse.github.io/ggsegPandora/reference/pandora_xtract_projection.md)

## Examples

``` r
plot(pandora_tractseg_striatal())
```
