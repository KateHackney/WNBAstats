#' @title WNBA Team’s Average Regular-Season Wins, Losses, and Winning Percentage
#' @description
#' Given a team name from the WNBA, the wnba_team_averages() function calls the WNBA_stats data and returns the average wins, losses, and winning percentage in the regular season of each team.
#' @param data data frame from WNBA
#' @param team character vector identifying the team
#' @importFrom dplyr filter summarise first
#' @returns A data frame with four columns:
#' * team: The team name
#' * avg_wins: The mean number of wins per regular season.
#' * avg_losses: The mean number of losses per regular season.
#' * avg_win_pct: The mean of the team's regular-season winning percentages.
#' @examples
#' wnba_team_averages(WNBA_stats, "Atlanta Dream")
#'
#' @export

wnba_team_averages <- function(data, team) {
  data |>
    dplyr::filter(season_type == "Regular") |>
    dplyr::summarise(
      team = dplyr::first(team),
      avg_wins = mean(w, na.rm = TRUE),
      avg_losses = mean(l, na.rm = TRUE),
      avg_win_pct = mean(win_pct, na.rm = TRUE)
    )
}
