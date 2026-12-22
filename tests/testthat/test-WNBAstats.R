# 1. season_filter()
test_that("season_filter returns data frame for requested year and type", {
  res <- season_filter(2024, "Regular")
  expect_s3_class(res, "data.frame")
  expect_true(all(res$year == 2024))
  expect_true(all(res$season_type == "Regular"))
})

test_that("season_filter handles Playoffs season_type", {
  res <- season_filter(2024, "Playoffs")
  expect_s3_class(res, "data.frame")
  expect_true(all(res$season_type == "Playoffs"))
})

# 2. franchise_filter()
test_that("franchise_filter returns rows only for the specified team_id", {
  res <- franchise_filter(1, "Regular")
  expect_s3_class(res, "data.frame")
  expect_true(all(res$team_id == 1))
  expect_true(all(res$season_type == "Regular"))
})

test_that("franchise_filter defaults to Regular season_type", {
  expect_equal(franchise_filter(1), franchise_filter(1, "Regular"))
})

# 3. panel()
test_that("panel returns a data frame with playoff columns and no id/season_type", {
  res <- panel(2020:2024)
  expect_s3_class(res, "data.frame")
  expect_true(all(c("po_w", "po_l") %in% names(res)))
  expect_false("id" %in% names(res))
  expect_false("season_type" %in% names(res))
})

test_that("panel filters to the requested seasons", {
  res <- panel(2020:2022)
  expect_true(all(res$year %in% 2020:2022))
  expect_true(nrow(res) > 0)
})

# 4. team_averages()
test_that("team_averages returns one row with expected columns", {
  res <- team_averages(1)
  expect_s3_class(res, "data.frame")
  expect_equal(nrow(res), 1)
  expect_true(all(c("team_id", "team", "avg_wins", "avg_losses", "avg_win_pct") %in% names(res)))
})

test_that("team_averages returns numeric averages within valid range", {
  res <- team_averages(1)
  expect_true(is.numeric(res$avg_wins))
  expect_true(res$avg_win_pct >= 0 && res$avg_win_pct <= 1)
})

# 5. regression_model()
test_that("regression_model returns an lm object", {
  p <- panel(2001:2026)
  m <- regression_model(p, "efg_pct", "tov", "reb")
  expect_s3_class(m, "lm")
})

test_that("regression_model adds team_id factor when team_effect = TRUE", {
  p <- panel(2001:2026)
  m <- regression_model(p, "efg_pct", "tov", team_effect = TRUE)
  expect_s3_class(m, "lm")
  expect_true(any(grepl("^team_id", names(coef(m)))))
})

# 6. plot_trend()
test_that("plot_trend returns a ggplot object", {
  d <- franchise_filter(1, "Regular")
  p <- plot_trend(d, x = "year", y = "pts")
  expect_s3_class(p, "ggplot")
})

test_that("plot_trend uses the specified axis labels", {
  d <- franchise_filter(1, "Regular")
  p <- plot_trend(d, x = "year", y = "pts")
  expect_equal(p$labels$x, "year")
  expect_equal(p$labels$y, "pts")
})

# 7. plot_dot()
test_that("plot_dot returns a ggplot object", {
  d <- season_filter(2024)
  p <- plot_dot(d, x = team, y = win_pct)
  expect_s3_class(p, "ggplot")
})

test_that("plot_dot builds without error", {
  d <- season_filter(2024)
  p <- plot_dot(d, x = team, y = win_pct)
  expect_no_error(ggplot2::ggplot_build(p))
})

test_that("plot_trend visual snapshot matches", {
  d <- franchise_filter(1, "Regular")
  vdiffr::expect_doppelganger(
    title = "plot_trend atlanta pts",
    fig = plot_trend(d, x = "year", y = "pts")
  )
})

test_that("plot_dot visual snapshot matches", {
  d <- season_filter(2024)
  vdiffr::expect_doppelganger(
    title = "plot_dot 2024 win_pct",
    fig = plot_dot(d, x = team, y = win_pct)
  )
})
