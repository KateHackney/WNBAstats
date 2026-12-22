df <- dplyr::tibble(
  team_id = 1,
  team = "Atlanta Dream",
  avg_wins = 314 / 19,
  avg_losses = 352 / 19,
  avg_win_pct = 0.4625263158
)

test_that("check one team's average record", {
  expect_equal(df, dplyr::as_tibble(team_averages(1)))
})

test_that("check for invalid input types", {
  expect_error(
    team_averages("1"),
    regexp = "team_id must be a numeric"
  )
  expect_error(
    team_averages(TRUE),
    regexp = "team_id must be a numeric"
  )
})
