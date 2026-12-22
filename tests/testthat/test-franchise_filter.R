df <- dplyr::tibble(
  year = 2026,
  team = "Atlanta Dream",
  season_type = "Regular",
  w = 30,
  l = 14
)

test_that("check the chosen team's record in one season", {
  atlanta <- franchise_filter(1, "Regular") |>
    dplyr::filter(year == 2026) |>
    dplyr::select(year, team, season_type, w, l)
  expect_equal(df, dplyr::as_tibble(atlanta))
})

test_that("check for invalid input types", {
  expect_error(
    franchise_filter("1"),
    regexp = "team_id must be a numeric"
  )
  expect_error(
    franchise_filter(1, 2026),
    regexp = "season_type must be a character"
  )
})
