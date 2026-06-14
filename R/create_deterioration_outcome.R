
#' Create future deterioration outcome
#'
#' @param data A data frame.
#' @param provider_col Character string giving the column name.
#' @param time_col Character string giving the column name.
#' @param value_col Character string giving the column name.
#' @param threshold Numeric parameter.
#' @export
create_deterioration_outcome <- function(data, provider_col, time_col,
                                         value_col, threshold = 1) {
  data |>
    dplyr::arrange(.data[[provider_col]], .data[[time_col]]) |>
    dplyr::group_by(.data[[provider_col]]) |>
    dplyr::mutate(
      future_value = dplyr::lead(.data[[value_col]]),
      future_change = future_value - .data[[value_col]],
      future_deterioration = as.integer(future_change > threshold)
    ) |>
    dplyr::ungroup() |>
    tibble::as_tibble()
}

