df <- dplyr::tibble(
  year = 2026,
  team = "Atlanta Dream",
  season_type = "Regular",
  w = 30,
  l = 14
)

test_that("check one team's record in the chosen season", {
  atlanta <- season_filter(2026) |>
    dplyr::filter(team == "Atlanta Dream") |>
    dplyr::select(year, team, season_type, w, l)
  expect_equal(df, dplyr::as_tibble(atlanta))
})

test_that("check for invalid input types", {
  expect_error(
    season_filter("2026"),
    regexp = "year must be a numeric"
  )
  expect_error(
    season_filter(2026, 1),
    regexp = "season_type must be a character"
  )
})
