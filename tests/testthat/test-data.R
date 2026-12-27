describe("pandora", {
  it("is a valid ggseg_atlas", {
    expect_s3_class(pandora(), "ggseg_atlas")
    expect_true(ggseg.formats::is_ggseg_atlas(pandora()))
  })

  it("renders with ggseg", {
    skip_if_not_installed("ggseg")
    skip_if_not_installed("vdiffr")
    vdiffr::expect_doppelganger(
      "pandora-2d",
      ggseg::brain_test_plot(pandora())
    )
  })

  it("renders with ggseg3d", {
    skip_if_not_installed("ggseg3d")
    p <- ggseg3d::ggseg3d(atlas = pandora())
    expect_s3_class(p, c("plotly", "htmlwidget"))
  })
})
