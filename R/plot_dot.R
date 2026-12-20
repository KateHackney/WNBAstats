#' @title Create a dot plot for WNBA stats
#' @description
#' Create a dot plot to visualize two variables from WNBA team statistics.
#'
#' @param data a data frame containing WNBA stats
#' @param x the column name for the x axis
#' @param y the column name for the y axis
#' @importFrom  ggplot2 ggplot
#' @returns a dot plot
#' @examples
#' season_2024 <- season_filter(2024)
#' plot_dot(season_2024, x = team, y = win_pct)
#' @export
plot_dot <- function(data, x, y) {
  ggplot2::ggplot(data, ggplot2::aes(x = {{ x }},
                                     y = {{ y }})) +
    ggplot2::geom_point() +
    ggplot2::theme_minimal() +
    ggplot2::theme(
      axis.text.x = ggplot2::element_text(angle = 90)
    )
}

