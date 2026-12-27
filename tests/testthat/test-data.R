atlas_specs <- list(
  pandora_xtract = list(fun = pandora_xtract, n = 42L),
  pandora_tractseg = list(fun = pandora_tractseg, n = 71L)
)

for (nm in names(atlas_specs)) {
  spec <- atlas_specs[[nm]]
  atlas <- spec$fun()

  describe(paste(nm, "atlas"), {
    it("is a valid tract atlas", {
      expect_s3_class(atlas, "ggseg_atlas")
      expect_s3_class(atlas, "tract_atlas")
      expect_true(ggseg.formats::is_ggseg_atlas(atlas))
    })

    it("has one label per bundle", {
      expect_length(ggseg.formats::atlas_labels(atlas), spec$n)
    })

    it("has one centerline per bundle", {
      expect_setequal(
        ggseg.formats::atlas_centerlines(atlas)$label,
        ggseg.formats::atlas_labels(atlas)
      )
    })

    it("uses the closed hemi vocabulary", {
      core <- ggseg.formats::atlas_core(atlas)
      expect_true(all(core$hemi %in% c("left", "right", "midline")))
      expect_identical(core$hemi == "left", startsWith(core$label, "lh_"))
      expect_identical(core$hemi == "right", startsWith(core$label, "rh_"))
    })

    it("gives every bundle a colour, shared across its hemispheres", {
      palette <- ggseg.formats::atlas_palette(atlas)
      expect_setequal(names(palette), ggseg.formats::atlas_labels(atlas))
      expect_false(anyNA(palette))
      left <- palette[startsWith(names(palette), "lh_")]
      right <- palette[sub("^lh_", "rh_", names(left))]
      expect_identical(unname(left), unname(right))
    })

    it("draws every bundle in at least one view", {
      expect_length(ggseg.formats::atlas_undrawn(atlas), 0L)
    })

    it("renders with ggseg", {
      skip_if_not_installed("ggseg")
      skip_if_not_installed("vdiffr")
      vdiffr::expect_doppelganger(
        paste0(nm, "-2d"),
        ggseg::brain_test_plot(atlas)
      )
    })

    it("renders with ggseg3d", {
      skip_if_not_installed("ggseg3d")
      p <- ggseg3d::ggseg3d(atlas = atlas)
      expect_s3_class(p, c("plotly", "htmlwidget"))
    })
  })
}

describe("pandora_tractseg", {
  it("leaves out the whole-callosum aggregate", {
    labels <- ggseg.formats::atlas_labels(pandora_tractseg())
    expect_false("cc" %in% labels)
    expect_true(all(paste0("cc_", 1:7) %in% labels))
  })
})
