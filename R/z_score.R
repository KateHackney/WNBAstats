#' @title Standardize a statistic within each season
#' @description
#' `wnba_z_score()` converts a statistic into a z-score within each season.
#' Each team is compared with the rest of the league that same year, so
#' teams from different eras can be compared fairly.
#' @param panel A team-season data frame from [wnba_team_panel()].
#' @param stat The name of the column to standardize, in quotes (e.g., "pts").
#' @returns The `panel` data frame with one new column, named after the stat
#'   with `_z` added (e.g., `pts_z`). A value of 0 is league average for that
#'   season, and 1 is one standard deviation above it.
#' @examples
#' panel <- wnba_team_panel()
#'
#' # Points per game compared with each season's league average
#' wnba_z_score(panel, "pts")
#'
#' # Three-point attempts
#' wnba_z_score(panel, "fg3a")
#'@importFrom rlang .data :=
#'@importFrom dplyr group_by mutate ungroup
#' @export
wnba_z_score <- function(panel, stat) {
  panel |>
    dplyr::group_by(year) |>
    dplyr::mutate(
      "{stat}_z" := (.data[[stat]] - mean(.data[[stat]])) / stats::sd(.data[[stat]])
    ) |>
    dplyr::ungroup()
}
