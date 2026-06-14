
#' Validate surveillance score
#'
#' @param data A data frame containing the outcome and score columns.
#' @param outcome_col Character string giving the binary outcome column.
#' @param score_col Character string giving the risk score column.
#'
#' @return A tibble containing sample size, event count, event rate, AUC, and Brier score.
#' @export
validate_surveillance <- function(data, outcome_col, score_col) {
  dat <- data |>
    dplyr::filter(!is.na(.data[[outcome_col]]), !is.na(.data[[score_col]]))

  auc <- as.numeric(pROC::auc(dat[[outcome_col]], dat[[score_col]], quiet = TRUE))
  brier <- mean((dat[[outcome_col]] - dat[[score_col]])^2)

  tibble::tibble(
    outcome = outcome_col,
    score = score_col,
    n = nrow(dat),
    events = sum(dat[[outcome_col]] == 1),
    event_rate = mean(dat[[outcome_col]] == 1),
    auc = auc,
    brier = brier
  )
}

