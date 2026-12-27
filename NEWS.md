# ggsegPandora 0.0.0.9000

- `pandora_xtract()`: the 42 Xtract bundles of the Pandora atlas collection as
  a tract atlas.
- `pandora_tractseg()`: 71 of the 72 TractSeg bundles. The `CC` whole-callosum
  aggregate is left out, since `cc_1` to `cc_7` already cover it.
- Family atlases with their own views, same colours as the whole method:
  `pandora_xtract_association()`, `pandora_xtract_projection()`,
  `pandora_xtract_limbic()`, `pandora_tractseg_association()`,
  `pandora_tractseg_thalamic()`, `pandora_tractseg_striatal()` and
  `pandora_tractseg_commissural()`.
- Family atlases are rebuilt against ggseg.formats 0.0.4.9075, which stops
  `atlas_region_keep()` leaving the other families' tracts behind as grey
  context. Hence the raised floor.
- Package scaffolded with `ggseg.extra::setup_atlas_repo()`.
