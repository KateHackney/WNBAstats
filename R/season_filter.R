#' @title Get WNBA team statistics for one season
#' @description
#' `season_filter()` returns team statistics from the [WNBA_stats] dataset
#' for a single year, for either the regular season or the playoffs.
#' @param year A four-digit year from 2001 to 2026 (e.g., 2024).
#' @param season_type Either "Regular" or "Playoffs". Defaults to "Regular".
#' @returns A data frame with one row per team.
#' @examples
#' season_filter(2024)
#' season_filter(2024, "Playoffs")
#' @importFrom dplyr filter
#' @importFrom rlang .env .data
#' @export
season_filter <- function(year, season_type = "Regular") {
  stopifnot(
    "year must be a numeric value" = is.numeric(year),
    "season_type must be a character string" = is.character(season_type)
  )

  dplyr::filter(WNBAstats::WNBA_stats,
                .data$year == .env$year,
                .data$season_type == .env$season_type)
}
