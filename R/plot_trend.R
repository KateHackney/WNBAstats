#' @title Relationship between different variables
#' @description
#' User imports the "y" variable they want. User imports the team at previous function. Then this function
#' create line to show the relationship between years and "y" varaible.
#' @param data data frame from WNBA
#' @param x year
#' @param y multiple variables pct pts etc
#' @importFrom ggplot2 ggplot
#' @importFrom rlang .data
#' @returns A line plot
#' @export
plot_trend <- function(data, x, y) {
  ggplot2::ggplot(data, ggplot2::aes(x = .data[[x]], y = .data[[y]])) +
    ggplot2::geom_line(color = "black", linewidth = 1.2) +
    ggplot2::geom_point(color = "blue", fill = "green", shape = 21, size = 3.5) +
    ggplot2::labs(x = x, y = y) +
    ggplot2::theme_minimal(base_size = 13)
}
