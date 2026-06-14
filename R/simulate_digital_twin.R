
#' Simulate digital-twin deployment
#'
#' @param data A data frame containing outcome and score columns.
#' @param outcome_col Character string giving the binary deterioration outcome column.
#' @param score_col Character string giving the risk score column used for prioritisation.
#' @param capacity Proportion of observations selected for review.
#' @param intervention_effect Proportion of reviewed deterioration events assumed preventable.
#' @param miss_cost Cost assigned to a missed deterioration event.
#' @param review_cost Cost assigned to each review.
#'
#' @return A tibble summarising reviews, prevented deteriorations, losses, and loss reduction.
#' @export
simulate_digital_twin <- function(data, outcome_col, score_col,
                                  capacity = 0.10,
                                  intervention_effect = 0.60,
                                  miss_cost = 15,
                                  review_cost = 1) {
  dat <- data |>
    dplyr::filter(!is.na(.data[[outcome_col]]), !is.na(.data[[score_col]])) |>
    dplyr::arrange(dplyr::desc(.data[[score_col]]))

  n_review <- ceiling(nrow(dat) * capacity)
  dat$reviewed <- 0
  dat$reviewed[seq_len(n_review)] <- 1

  prevented <- sum(dat[[outcome_col]] * dat$reviewed * intervention_effect)
  loss_no_surveillance <- sum(dat[[outcome_col]] * miss_cost)
  loss_surveillance <- loss_no_surveillance -
    prevented * miss_cost + n_review * review_cost

  tibble::tibble(
    capacity = capacity,
    reviews = n_review,
    prevented_deteriorations = prevented,
    loss_no_surveillance = loss_no_surveillance,
    loss_surveillance = loss_surveillance,
    loss_reduction_percent =
      100 * (loss_no_surveillance - loss_surveillance) / loss_no_surveillance
  )
}

