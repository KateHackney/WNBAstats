#' @title Build a WNBA team-season panel
#' @description
#' `panel()` combines regular season and playoff results from the
#' [WNBA_stats] dataset into one row per team per season. Each team keeps the
#' same `team_id` across relocations, so franchises can be followed over time.
#' @param seasons A vector of four-digit years from 2001 to 2026.
#'   Defaults to 2001:2026.
#' @importFrom dplyr filter select left_join mutate
#' @importFrom rlang .data
#' @returns A data frame with one row per team-season. It has the regular
#'   season columns from [WNBA_stats] (without `id` and `season_type`), plus
#'   `po_w` and `po_l`, the team's playoff wins and losses (0 if it missed
#'   the playoffs). See [WNBA_stats] for a description of each column.
#' @examples
#' # All seasons from 2001 to 2026
#' panel()
#'
#' # Only 2020 to 2024
#' panel(2020:2024)
#' @export
panel <- function(seasons = 2001:2026) {
  stopifnot("seasons must be a numeric value" = is.numeric(seasons))

  regular <- dplyr::filter(WNBAstats::WNBA_stats,
                           .data$year %in% seasons,
                           .data$season_type == "Regular")

  playoffs <- WNBAstats::WNBA_stats |>
    dplyr::filter(.data$season_type == "Playoffs") |>
    dplyr::select("team_id", "year", po_w = "w", po_l = "l")

  regular |>
    dplyr::left_join(playoffs, by = c("team_id", "year")) |>
    dplyr::mutate(
      po_w = ifelse(is.na(.data$po_w), 0, .data$po_w),
      po_l = ifelse(is.na(.data$po_l), 0, .data$po_l)
    ) |>
    dplyr::select(-"id", -"season_type")
}
