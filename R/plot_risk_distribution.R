
#' Plot risk distribution
#'
#' @param data A data frame.
#' @param risk_col Character string giving the column name.
#' @export
plot_risk_distribution <- function(data, risk_col = "risk_crbhsf") {
  ggplot2::ggplot(data, ggplot2::aes(x = .data[[risk_col]])) +
    ggplot2::geom_histogram(bins = 30) +
    ggplot2::theme_minimal() +
    ggplot2::labs(
      title = "Distribution of CRBHSF risk scores",
      x = "Risk score",
      y = "Count"
    )
}

