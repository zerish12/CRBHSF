
#' Fit lightweight Bayesian surveillance model
#'
#' @param data A data frame.
#' @param y_col Character string giving the column name.
#' @param n_col Character string giving the column name.
#' @param alpha0 Numeric parameter.
#' @param beta0 Numeric parameter.
#' @export
fit_bayesian_surveillance <- function(data, y_col, n_col,
                                      alpha0 = 2, beta0 = 2) {
  out <- data
  y <- out[[y_col]]
  n <- out[[n_col]]

  out$posterior_alpha <- y + alpha0
  out$posterior_beta <- n - y + beta0
  out$posterior_mean <- out$posterior_alpha /
    (out$posterior_alpha + out$posterior_beta)
  out$risk_bayes <- 1 - out$posterior_mean

  tibble::as_tibble(out)
}

