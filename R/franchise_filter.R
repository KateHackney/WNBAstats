#' @title Get WNBA statistics for one franchise
#' @description
#' `franchise_filter()` returns every season of statistics from the
#' [WNBA_stats] dataset for one franchise, for either the regular season,
#' the playoffs, or both.
#' @param team_id An id number (1-15) that is associated with a single
#' franchise, to account for team name changes over time, that appears
#' in [WNBA_stats].
#' @param season_type Either "Regular" or "Playoffs". Defaults to "NULL",
#' meaning that if no value is entered than the function will return both
#' "Regular" and "Playoffs" season types.
#' @returns A data frame with one row per team in a single franchise.
#' @examples
#' franchise_filter("1")
#' franchise_filter("1", "Playoffs")
#' @importFrom dplyr filter
#' @importFrom rlang .env .data
#' @export

franchise_filter <- function(team_id, season_type = NULL) {
  out <- filter(WNBA_stats, .data$team_id == .env$team_id)

  if (!is.null(season_type)) {
    out <- filter(out, .data$season_type == .env$season_type)
  }

  return(out)
}
