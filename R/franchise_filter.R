#' @title Get WNBA statistics for one franchise
#' @description
#' `franchise_filter()` returns every season of statistics from the
#' [WNBA_stats] dataset for one franchise, for the regular season, the
#' playoffs, or both.
#' @param team_id A franchise id number (1-20) from [WNBA_stats]. It stays
#'   the same when a team changes its name or city.
#' @param season_type Either "Regular" or "Playoffs".
#' @returns A data frame with one row per season (and season type) for that
#'   franchise.
#' @examples
#' franchise_filter(1)
#' franchise_filter(1, "Playoffs")
#' @importFrom dplyr filter
#' @importFrom rlang .env .data
#' @export
franchise_filter <- function(team_id, season_type = "Regular") {
  dplyr::filter(WNBAstats::WNBA_stats,
                .data$team_id == .env$team_id,
                .data$season_type == .env$season_type)
}
