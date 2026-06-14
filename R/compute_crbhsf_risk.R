
#' Compute CRBHSF risk score
#'
#' @param data A data frame.
#' @param bayes_risk_col Character string giving the column name.
#' @param trust_col Character string giving the column name.
#' @param lambda Numeric parameter.
#' @export
compute_crbhsf_risk <- function(data, bayes_risk_col = "risk_bayes",
                                trust_col = "latent_trust",
                                lambda = 0.20) {
  out <- data
  out$risk_crbhsf <- out[[bayes_risk_col]] +
    lambda * (1 - out[[trust_col]])
  out$risk_crbhsf <- pmin(pmax(out$risk_crbhsf, 0), 1)
  tibble::as_tibble(out)
}

