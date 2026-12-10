#' @title Get WNBA team statistics for one season
#' @description
#' `team_filter()` returns team statistics from the [WNBA_stats] dataset
#' for a single season, for either the regular season or the playoffs.
#' @param season A four-digit year from 2001 to 2026 (e.g., 2024).
#' @param season_type Either "Regular" or "Playoffs". Defaults to "Regular".
#' @returns A data frame with one row per team.
#' @examples
#' team_filter(2024)
#' team_filter(2024, "Playoffs")
#' @importFrom dplyr filter
#' @importFrom rlang .env
#' @export
season_filter <- function(season, season_type = "Regular") {
  filter(WNBA_stats, year == season, season_type == .env$season_type)
}

