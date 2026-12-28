# Changelog

## ggsegPandora 0.0.0.9000

- [`pandora_xtract()`](https://ggsegverse.github.io/ggsegPandora/reference/pandora_xtract.md):
  the 42 Xtract bundles of the Pandora atlas collection as a tract
  atlas.
- [`pandora_tractseg()`](https://ggsegverse.github.io/ggsegPandora/reference/pandora_tractseg.md):
  71 of the 72 TractSeg bundles. The `CC` whole-callosum aggregate is
  left out, since `cc_1` to `cc_7` already cover it.
- Family atlases with their own views, same colours as the whole method:
  [`pandora_xtract_association()`](https://ggsegverse.github.io/ggsegPandora/reference/pandora_xtract_association.md),
  [`pandora_xtract_projection()`](https://ggsegverse.github.io/ggsegPandora/reference/pandora_xtract_projection.md),
  [`pandora_xtract_limbic()`](https://ggsegverse.github.io/ggsegPandora/reference/pandora_xtract_limbic.md),
  [`pandora_tractseg_association()`](https://ggsegverse.github.io/ggsegPandora/reference/pandora_tractseg_association.md),
  [`pandora_tractseg_thalamic()`](https://ggsegverse.github.io/ggsegPandora/reference/pandora_tractseg_thalamic.md),
  [`pandora_tractseg_striatal()`](https://ggsegverse.github.io/ggsegPandora/reference/pandora_tractseg_striatal.md)
  and
  [`pandora_tractseg_commissural()`](https://ggsegverse.github.io/ggsegPandora/reference/pandora_tractseg_commissural.md).
- Family atlases are rebuilt against ggseg.formats 0.0.4.9075, which
  stops
  [`atlas_region_keep()`](https://ggsegverse.github.io/ggseg.formats/reference/region_manipulation.html)
  leaving the other families’ tracts behind as grey context. Hence the
  raised floor.
- Package scaffolded with
  [`ggseg.extra::setup_atlas_repo()`](https://ggsegverse.github.io/ggseg.extra/reference/setup_atlas_repo.html).
