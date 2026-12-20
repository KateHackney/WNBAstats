#' @title WNBA Team’s Average Regular-Season Wins, Losses, and Winning
#' Percentage
#' @description
#' Given a team name from the WNBA, the team_averages() function calls the
#' stats data and returns the average wins, losses, and winning percentage in
#' the regular season of each team.
#' @param data data frame from [WNBA_stats].
#' @param team_id numeric vector identifying the franchise
#' @importFrom dplyr filter summarise first
#' @importFrom rlang .data .env
#' @returns A data frame with four columns:
#' * team: The team name
#' * avg_wins: The mean number of wins per regular season.
#' * avg_losses: The mean number of losses per regular season.
#' * avg_win_pct: The mean of the team's regular-season winning percentages.
#' @examples
#' team_averages(1)
#'
#' @export
team_averages <- function(team_id, data = WNBAstats::WNBA_stats) {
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
