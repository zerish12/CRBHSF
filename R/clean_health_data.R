
#' Clean healthcare surveillance data
#'
#' @param data A data frame.
#' @param provider_col Character string giving the column name.
#' @param time_col Character string giving the column name.
#' @export
clean_health_data <- function(data, provider_col, time_col) {
  stopifnot(is.data.frame(data))
  data |>
    dplyr::filter(!is.na(.data[[provider_col]]), !is.na(.data[[time_col]])) |>
    dplyr::arrange(.data[[provider_col]], .data[[time_col]]) |>
    tibble::as_tibble()
}

