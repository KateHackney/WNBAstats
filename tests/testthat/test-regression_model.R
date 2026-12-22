df <- dplyr::tibble(
  term = c("(Intercept)", "reb", "pts")
)

test_that("check the model has the chosen predictors", {
  model <- regression_model(panel(), "reb", "pts")
  expect_equal(df, dplyr::tibble(term = names(coef(model))))
})

test_that("check for invalid input types", {
  expect_error(
    regression_model(panel(), 5),
    regexp = "variable must be a character"
  )
  expect_error(
    regression_model(panel(), "reb", response = 1),
    regexp = "response must be a character"
  )
})
