#' @title Build a WNBA team-season panel
#' @description
#' `wnba_team_panel()` combines regular season and playoff results from the
#' [WNBA_stats] dataset into one row per team per season. Each team keeps the
#' same `team_id` across relocations, so franchises can be followed over time.
#' @param seasons A vector of four-digit years from 2001 to 2026.
#'   Defaults to 2001:2026.
#' @importFrom dplyr filter select left_join mutate
#' @returns A data frame with one row per team-season. It has the regular
#'   season columns from [WNBA_stats] (without `id` and `season_type`), plus
#'   `po_w` and `po_l`, the team's playoff wins and losses (0 if it missed
#'   the playoffs). See [WNBA_stats] for a description of each column.
#' @examples
#' # All seasons from 2001 to 2026
#' wnba_team_panel()
#'
#' # Only 2020 to 2024
#' wnba_team_panel(2020:2024)
#' @export
wnba_team_panel <- function(seasons = 2001:2026) {

  regular <- dplyr::filter(WNBA_stats, year %in% seasons, season_type == "Regular")

  playoffs <- WNBA_stats |>
    dplyr::filter(season_type == "Playoffs") |>
    dplyr::select(team_id, year, po_w = w, po_l = l)

  regular |>
    dplyr::left_join(playoffs, by = c("team_id", "year")) |>
    dplyr::mutate(
      po_w = ifelse(is.na(po_w), 0, po_w),
      po_l = ifelse(is.na(po_l), 0, po_l)
    ) |>
    dplyr::select(-id, -season_type)
}
