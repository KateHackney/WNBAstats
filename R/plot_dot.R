#' @title Create a dot plot for WNBA stats
#' @description
#' Create a dot plot to visualize two variables from WNBA team statistics.
#'
#' @param data A data frame containing WNBA stats, such as [WNBA_stats] or
#'   the output of [season_filter()].
#' @param x The column for the x axis, without quotes (e.g., team).
#' @param y The numeric column for the y axis, without quotes (e.g., win_pct).
#' @importFrom  ggplot2 ggplot
#' @returns A ggplot dot plot.
#' @examples
#' season_2024 <- season_filter(2024)
#' plot_dot(season_2024, x = team, y = win_pct)
#' @export
plot_dot <- function(data, x, y) {
  stopifnot(
    "data must be a data frame" = is.data.frame(data),
    "y must be a numeric column" = is.numeric(dplyr::pull(data, {{ y }}))
  )

  ggplot2::ggplot(data, ggplot2::aes(x = {{ x }},
                                     y = {{ y }})) +
    ggplot2::geom_point() +
    ggplot2::theme_minimal() +
    ggplot2::theme(
      axis.text.x = ggplot2::element_text(angle = 90)
    )
}
