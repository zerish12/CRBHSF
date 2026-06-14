
#' Plot ablation AUC
#'
#' @param ablation_results Function argument.
#' @export
plot_ablation_auc <- function(ablation_results) {
  ggplot2::ggplot(ablation_results,
                  ggplot2::aes(x = score, y = auc)) +
    ggplot2::geom_col() +
    ggplot2::coord_flip() +
    ggplot2::theme_minimal() +
    ggplot2::labs(
      title = "Incremental predictive value of CRBHSF components",
      x = "Model component",
      y = "AUC"
    )
}

