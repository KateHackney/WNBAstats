df <- dplyr::tibble(
  x = 2026,
  y = 0.682
)

test_that("check the plot shows the chosen team's win_pct by year", {
  atlanta <- franchise_filter(1, "Regular")
  points <- ggplot2::layer_data(plot_trend(atlanta, "year", "win_pct"))
  point_2026 <- dplyr::filter(points, x == 2026)
  expect_equal(df, dplyr::as_tibble(point_2026[c("x", "y")]))
})

test_that("check for invalid input types", {
  atlanta <- franchise_filter(1, "Regular")
  expect_error(
    plot_trend(atlanta, "year", 5),
    regexp = "y must be a character"
  )
  expect_error(
    plot_trend(atlanta, 2026, "win_pct"),
    regexp = "x must be a character"
  )
})
