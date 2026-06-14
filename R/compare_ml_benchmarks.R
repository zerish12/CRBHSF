
#' Compare simple machine-learning benchmarks
#'
#' @param data A data frame.
#' @param outcome_col Character string giving the column name.
#' @param predictor_cols Character vector of predictor column names.
#' @export
compare_ml_benchmarks <- function(data, outcome_col, predictor_cols) {
  dat <- data |>
    dplyr::select(dplyr::all_of(c(outcome_col, predictor_cols))) |>
    stats::na.omit()

  f <- stats::as.formula(
    paste(outcome_col, "~", paste(predictor_cols, collapse = " + "))
  )

  fit <- stats::glm(f, data = dat, family = stats::binomial())
  dat$logistic_score <- stats::predict(fit, type = "response")

  validate_surveillance(dat, outcome_col, "logistic_score")
}

