
#' Estimate latent organisational trust
#'
#' @param data A data frame.
#' @param anomaly_col Character string giving the column name.
#' @param corruption_col Character string giving the column name.
#' @param cyber_col Character string giving the column name.
#' @param missing_col Character string giving the column name.
#' @param delay_col Character string giving the column name.
#' @export
estimate_latent_trust <- function(data, anomaly_col = NULL, corruption_col = NULL,
                                  cyber_col = NULL, missing_col = NULL,
                                  delay_col = NULL) {
  out <- data
  getv <- function(col) if (!is.null(col)) out[[col]] else 0

  anomaly <- getv(anomaly_col)
  corruption <- getv(corruption_col)
  cyber <- getv(cyber_col)
  missing <- getv(missing_col)
  delay <- getv(delay_col)

  trust <- 1 - 0.20 * anomaly - 0.30 * corruption -
    0.25 * cyber - 0.35 * missing - 0.15 * delay

  out$latent_trust <- pmin(pmax(trust, 0.05), 1)
  tibble::as_tibble(out)
}

