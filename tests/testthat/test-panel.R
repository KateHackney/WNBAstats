df <- dplyr::tibble(
  year = 2026,
  team = "Atlanta Dream",
  w = 30,
  l = 14,
  po_w = 8,
  po_l = 4
)

test_that("check one team's regular season and playoff record", {
  atlanta <- panel(2026) |>
    dplyr::filter(team_id == 1) |>
    dplyr::select(year, team, w, l, po_w, po_l)
  expect_equal(df, dplyr::as_tibble(atlanta))
})

test_that("check for invalid input types", {
  expect_error(
    panel("2026"),
    regexp = "seasons must be a numeric"
  )
  expect_error(
    panel(c("2025", "2026")),
    regexp = "seasons must be a numeric"
  )
})
