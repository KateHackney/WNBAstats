#' @title Fit a multiple regression on team-season data
#' @description
#' `regression_model()` fits a multiple regression of a team outcome on the
#' explanatory variables you choose. All variables are standardized, so the
#' coefficients can be compared directly. You can also include team as a
#' factor, which compares each franchise against its own average.
#' @param panel A team-season data frame from [panel()].
#' @param ... Explanatory variable names, in quotes (e.g., "efg_pct", "tov").
#' @param response The outcome variable, in quotes. Defaults to "win_pct".
#' @param team_effect If `TRUE`, adds team as a factor so each franchise has
#'   its own baseline. Defaults to `FALSE`.
#' @importFrom stats lm as.formula
#' @returns An `lm` model object. Use `summary()` on it to see the
#'   standardized coefficients, standard errors and p-values. Use `plot` to
#'   check the regression assumptions with four diagnostic residuals vs fitted
#'   values (linearity), a Q-Q plot (normality of residuals), scale-location
#'   (constant variance), and residuals vs leverage (influential points). Or
#'   use `predict()` to return the model's fitted values per row or input new
#'   values whose outcomes the model will predict.
#' @examples
#' panel_name <- panel()
#'
#' # Win percentage on shooting, turnovers and rebounds
#' model <- regression_model(panel_name, "efg_pct", "tov", "reb")
#' summary(model)
#'
#' # Same model, comparing each team with itself over time
#' model_team <- regression_model(panel_name, "efg_pct", "tov", "reb",
#'                                team_effect = TRUE)
#' summary(model_team)
#' @export
regression_model <- function(panel, ..., response = "win_pct",
                             team_effect = FALSE) {
  vars <- c(...)
  stopifnot(
    "each variable must be a character string" = is.character(vars),
    "response must be a character string" = is.character(response)
  )

  model_data <- as.data.frame(scale(panel[c(response, vars)]))
  formula_text <- paste(response, "~", paste(vars, collapse = " + "))

  if (team_effect) {
    model_data$team_id <- factor(panel$team_id)
    formula_text <- paste(formula_text, "+ team_id")
  }

  stats::lm(stats::as.formula(formula_text), data = model_data)
}
