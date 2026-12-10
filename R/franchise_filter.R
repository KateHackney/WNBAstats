#' @title Get WNBA statistics for one franchise
#' @description
#' `franchise_filter()` returns every season of statistics from the
#' [WNBA_stats] dataset for one team, for either the regular season
#' or the playoffs.
#' @param team A team name as it appears in [WNBA_stats] (e.g., "Las Vegas Aces").
#' @param season_type Either "Regular" or "Playoffs". Defaults to "Regular".
#' @returns A data frame with one row per season.
#' @examples
#' franchise_filter("Las Vegas Aces")
#' franchise_filter("Las Vegas Aces", "Playoffs")
#' @importFrom dplyr filter
#' @importFrom rlang .env .data
#' @export
franchise_filter <- function(team, season_type = "Regular") {
  filter(WNBA_stats, .data$team == .env$team, season_type == .env$season_type)
}
