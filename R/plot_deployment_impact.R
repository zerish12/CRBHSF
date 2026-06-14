
#' Plot digital-twin deployment impact
#'
#' @param deployment_results Optional deployment results returned by simulate_digital_twin().
#' @export
plot_deployment_impact <- function(deployment_results) {
  ggplot2::ggplot(deployment_results,
                  ggplot2::aes(x = factor(capacity),
                               y = loss_reduction_percent)) +
    ggplot2::geom_col() +
    ggplot2::theme_minimal() +
    ggplot2::labs(
      title = "Digital-twin deployment impact",
      x = "Review capacity",
      y = "Loss reduction (%)"
    )
}

