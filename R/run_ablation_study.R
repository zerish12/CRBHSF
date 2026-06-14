#' Run CRBHSF ablation study
#'
#' Evaluates the incremental predictive contribution of multiple
#' surveillance risk scores by calculating validation metrics for each
#' score against a common binary outcome.
#'
#' @param data A data frame containing the outcome and score columns.
#' @param outcome_col Character string giving the binary outcome column.
#' @param score_cols Character vector giving the surveillance score columns
#'   to evaluate. Defaults to `risk_bayes`, `latent_trust`, `crpr`, and
#'   `risk_crbhsf`.
#'
#' @return A tibble containing validation metrics for each score column,
#' including sample size, event count, event rate, AUC, and Brier score.
#'
#' @export
run_ablation_study <- function(data,
                               outcome_col,
                               score_cols = c("risk_bayes",
                                              "latent_trust",
                                              "crpr",
                                              "risk_crbhsf")) {
  purrr::map_dfr(score_cols, function(score_name) {
    validate_surveillance(data, outcome_col, score_name)
  })
}
