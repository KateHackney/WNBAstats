#' @title Get WNBA team statistics for one season
#' @description
#' `wnba_team_stats()` returns team statistics from the [WNBA_stats] dataset
#' for a single season, for either the regular season or the playoffs.
#' @param season A four-digit year from 2001 to 2026 (e.g., 2024).
#' @param season_type Either "Regular" or "Playoffs". Defaults to "Regular".
#' @returns A data frame with one row per team and the same 39 columns as
#'   [WNBA_stats]. See [WNBA_stats] for a description of each column.
#' @examples
#' # Regular season team stats for 2024
#' wnba_team_stats(2024)
#'
#' # Playoff team stats for 2024
#' wnba_team_stats(2024, "Playoffs")
#' @export
wnba_team_stats <- function(season, season_type = "Regular") {
  data <- WNBAstats::WNBA_stats
  data[data$year == season & data$season_type == season_type, ]
}
