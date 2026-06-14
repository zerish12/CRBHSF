
#' Compute Cyber-Resilience Pressure Ratio
#'
#' @param data A data frame.
#' @param bayes_risk_col Character string giving the column name.
#' @param trust_col Character string giving the column name.
#' @export
compute_crpr <- function(data, bayes_risk_col = "risk_bayes",
                         trust_col = "latent_trust") {
  out <- data
  out$crpr <- out[[bayes_risk_col]] * (1 - out[[trust_col]])
  tibble::as_tibble(out)
}

