
#' Estimate expected value of intervention benefit
#'
#' @param data A data frame.
#' @param risk_col Character string giving the column name.
#' @param review_cost Numeric parameter.
#' @param miss_cost Numeric parameter.
#' @param threshold Numeric parameter.
#' @export
estimate_evib <- function(data, risk_col = "risk_crbhsf",
                          review_cost = 1, miss_cost = 10,
                          threshold = 0.50) {
  out <- data
  risk <- out[[risk_col]]

  loss_no_action <- risk * miss_cost
  loss_intervention <- review_cost

  out$evib <- loss_no_action - loss_intervention
  out$recommended_action <- ifelse(
    risk >= threshold & out$evib > 0,
    "review",
    "monitor"
  )

  tibble::as_tibble(out)
}

