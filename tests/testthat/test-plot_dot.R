df <- dplyr::tibble(
  x = 91.3,
  y = 84.4
)

test_that("check the dot for Atlanta's 2026 points and opponent points", {
  dots <- ggplot2::layer_data(plot_dot(season_filter(2026), pts, opp_pts))
  expect_equal(df, dplyr::as_tibble(dots[1, c("x", "y")]))
})

test_that("check for invalid input types", {
  expect_error(
    plot_dot("WNBA_stats", pts, opp_pts),
    regexp = "data must be a data frame"
  )
  expect_error(
    plot_dot(WNBA_stats, pts, team),
    regexp = "y must be a numeric"
  )
})
