#' @title WNBA Team’s Average Regular-Season Wins, Losses, and Winning
#' Percentage
#' @description
#' Given a franchise's team_id, `team_averages()` uses the [WNBA_stats] data
#' and returns the team's average wins, losses, and winning percentage in the
#' regular season.
#' @param team_id A franchise id number (1-20) from [WNBA_stats].
#' @param data A data frame from [WNBA_stats]. Defaults to [WNBA_stats].
#' @importFrom dplyr filter arrange summarise last
#' @importFrom rlang .data .env
#' @returns A data frame with one row and five columns:
#' * team_id: The franchise id number.
#' * team: The team's most recent name.
#' * avg_wins: The mean number of wins per regular season.
#' * avg_losses: The mean number of losses per regular season.
#' * avg_win_pct: The mean of the team's regular-season winning percentages.
#' @examples
#' team_averages(1)
#'
#' @export
team_averages <- function(team_id, data = WNBAstats::WNBA_stats) {
  stopifnot("team_id must be a numeric value" = is.numeric(team_id),
    "team_id must be a single team" = length(team_id) == 1)

  data |>
    dplyr::filter(.data$season_type == "Regular",
                  .data$team_id == .env$team_id) |>
    dplyr::arrange(.data$year) |>
    dplyr::summarise(
      team_id     = .env$team_id,
      team        = dplyr::last(.data$team),
      avg_wins    = mean(.data$w, na.rm = TRUE),
      avg_losses  = mean(.data$l, na.rm = TRUE),
      avg_win_pct = mean(.data$win_pct, na.rm = TRUE)
    )
}
