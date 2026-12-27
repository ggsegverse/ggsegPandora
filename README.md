

<!-- README.md is generated from README.qmd. Please edit that file -->

# ggsegPandora <img src="man/figures/logo.png" align="right" height="138.5" />

<!-- badges: start -->

[![R-CMD-check](https://github.com/ggsegverse/ggsegPandora/actions/workflows/R-CMD-check.yaml/badge.svg)](https://github.com/ggsegverse/ggsegPandora/actions/workflows/R-CMD-check.yaml)
[![Lifecycle:
experimental](https://img.shields.io/badge/lifecycle-experimental-orange.svg)](https://lifecycle.r-lib.org/articles/stages.html#experimental)
<!-- badges: end -->

White-matter bundle atlases from the
[Pandora](https://github.com/MASILab/Pandora-WhiteMatterAtlas)
collection for the ggsegverse, as tract atlases for
[ggseg](https://ggseg.github.io/ggseg/) and
[ggseg3d](https://ggseg.github.io/ggseg3d/).

Each method comes as one whole atlas and as families of bundles with
their own views, so the panels stay readable. Colours are the same in
both.

| Atlas | Function | Bundles |
|----|----|----|
| Xtract | `pandora_xtract()` | 42 |
| Xtract association | `pandora_xtract_association()` | 20 |
| Xtract projection | `pandora_xtract_projection()` | 10 |
| Xtract limbic and commissural | `pandora_xtract_limbic()` | 12 |
| TractSeg | `pandora_tractseg()` | 71 (the `CC` aggregate is left out) |
| TractSeg association | `pandora_tractseg_association()` | 20 |
| TractSeg thalamic projection | `pandora_tractseg_thalamic()` | 18 |
| TractSeg striatal and pontine projection | `pandora_tractseg_striatal()` | 20 |
| TractSeg commissural and cerebellar | `pandora_tractseg_commissural()` | 13 |

## Atlas Citation

> Hansen CB, Yang Q, Lyu I, et al. (2021). “Pandora: 4-D White Matter
> Bundle Population-Based Atlases Derived from Diffusion MRI Fiber
> Tractography.” *Neuroinformatics*, 19, 447-460. DOI:
> [10.1007/s12021-020-09497-1](https://doi.org/10.1007/s12021-020-09497-1)

The Pandora atlases are distributed under [CC BY
4.0](https://creativecommons.org/licenses/by/4.0/).

If you use this atlas in your work, please cite both the original atlas
publication and the ggseg package:

> Mowinckel AM, Vidal-Pineiro D (2020). “Visualization of Brain
> Statistics With R Packages ggseg and ggseg3d.” *Advances in Methods
> and Practices in Psychological Science*, 3(4), 466-483. DOI:
> [10.1177/2515245920928009](https://doi.org/10.1177/2515245920928009)

## Installation

We recommend installing the ggseg-atlases through the ggsegverse
[r-universe](https://ggsegverse.r-universe.dev/#builds):

``` r
options(repos = c(
  ggsegverse = "https://ggsegverse.r-universe.dev",
  CRAN = "https://cloud.r-project.org"
))

install.packages("ggsegPandora")
```

You can install this package from [GitHub](https://github.com/) with:

``` r
# install.packages("pak")
pak::pak("ggsegverse/ggsegPandora")
```

## Usage

``` r
library(ggsegPandora)
library(ggseg.formats)

plot(pandora_xtract())
```

<img src="man/figures/README-plot-xtract-1.png" style="width:100.0%" />

``` r
plot(pandora_tractseg())
```

<img src="man/figures/README-plot-tractseg-1.png"
style="width:100.0%" />

The family atlases draw fewer bundles per panel:

``` r
plot(pandora_xtract_association())
```

<img src="man/figures/README-plot-xtract-families-1.png"
style="width:100.0%" />

``` r
plot(pandora_xtract_projection())
```

<img src="man/figures/README-plot-xtract-families-2.png"
style="width:100.0%" />

``` r
plot(pandora_xtract_limbic())
```

<img src="man/figures/README-plot-xtract-families-3.png"
style="width:100.0%" />

``` r
plot(pandora_tractseg_association())
```

<img src="man/figures/README-plot-tractseg-families-1.png"
style="width:100.0%" />

``` r
plot(pandora_tractseg_thalamic())
```

<img src="man/figures/README-plot-tractseg-families-2.png"
style="width:100.0%" />

``` r
plot(pandora_tractseg_striatal())
```

<img src="man/figures/README-plot-tractseg-families-3.png"
style="width:100.0%" />

``` r
plot(pandora_tractseg_commissural())
```

<img src="man/figures/README-plot-tractseg-families-4.png"
style="width:100.0%" />

All atlases also carry 3D geometry, for `ggseg3d::ggseg3d()`.

## Code of Conduct

Please note that the ggsegPandora project is released with a
[Contributor Code of
Conduct](https://contributor-covenant.org/version/2/1/CODE_OF_CONDUCT.html).
By contributing to this project, you agree to abide by its terms.
