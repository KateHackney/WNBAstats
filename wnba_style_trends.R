#' @title WNBA Team’s Average Regular-Season Wins, Losses, and Winning Percentage
#' @description
#' Given a team name from the WNBA, the wnba_team_averages() function calls the WNBA_stats data and returns the average wins, losses, and winning percentage in the regular season of each team.
#' @param number Scalar numeric vector identifying an xkcd comic number
#' @importFrom dplyr
#' @returns A data frame with four columns:
#' * team: The team name
#' * avg_wins: The mean number of wins per regular season.
#' * avg_losses: The mean number of losses per regular season.
#' * avg_win_pct: The mean of the team's regular-season winning percentages.
#' @examples
#' wnba_team_averages <- function("Atlanta Dream")
#'
#' @export

wnba_team_averages <- function(team) {
  Wnba_stats |>
    filter(season_type == "Regular") |>
    summarise(
      team = first(team),
      avg_wins = mean(w, na.rm = TRUE),
      avg_losses = mean(l, na.rm = TRUE),
      avg_win_pct = mean(win_pct, na.rm = TRUE)
    )
}

