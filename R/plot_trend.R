#' @title Plot a team statistic over time
#' @description
#' `plot_trend()` draws a line plot of one statistic across seasons. Filter
#' [WNBA_stats] first, for example with [franchise_filter()], then pass the
#' x and y column names in quotes.
#' @param data A data frame from [WNBA_stats], such as the output of
#'   [franchise_filter()].
#' @param x The column for the x-axis, in quotes. Defaults to "year".
#' @param y The statistic to plot, in quotes (e.g., "pts", "win_pct").
#' @returns A ggplot line plot.
#' @examples
#' plot_trend(franchise_filter(1, "Regular"), "year", "pts")
#' @importFrom rlang .data
#' @export
plot_trend <- function(data = WNBAstats::WNBA_stats, x = "year", y) {
  stopifnot(
    "x must be a character string" = is.character(x),
    "y must be a character string" = is.character(y)
  )

  ggplot2::ggplot(data, ggplot2::aes(x = .data[[x]], y = .data[[y]])) +
    ggplot2::geom_line(color = "black", linewidth = 1.2) +
    ggplot2::geom_point(
      color = "blue", fill = "green", shape = 21, size = 3.5
    ) +
    ggplot2::labs(x = x, y = y) +
    ggplot2::theme_minimal(base_size = 13)
}
