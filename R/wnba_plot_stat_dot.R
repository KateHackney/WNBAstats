#' @title create a dot plot for WNBA stats
#' @description
#' create a dot plot to visualize two varaibles between WNBA stats
#'
#' @param data a data frame containing WNBA stats
#' @param x the column name for the x aixs
#' @param y the column name for the y axis
#' @importFrom  ggplot2 ggplot
#' @returns a dot plot
#' @export


wnba_plot_dot <- function(data, x, y) {

  ggplot2::ggplot(data, ggplot2::aes(x = {{ x }},
                                     y = {{ y }})) +
    ggplot2::geom_point() +
    ggplot2::theme_minimal() +
    ggplot2::theme(
      axis.text.x = ggplot2::element_text(angle = 90)
    )
}

