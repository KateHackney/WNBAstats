df <- dplyr::tibble(
  id = 1,
  team = "Atlanta Dream",
  team_id = 1,
  conf = "East",
  year = 2026
)

test_that("check the first row of the data", {
  expect_equal(df, dplyr::as_tibble(WNBA_stats)[1, 1:5])
})

test_that("check the data has regular season and playoff rows", {
  expect_setequal(unique(WNBA_stats$season_type), c("Regular", "Playoffs"))
})

test_that("check the data looks the same as the snapshot", {
  # first 3 rows and 5 columns, with the line of column classes removed
  expect_snapshot(
    cat(format(dplyr::as_tibble(WNBA_stats)[1:3, 1:5])[-3L], sep = "\n")
  )
})
