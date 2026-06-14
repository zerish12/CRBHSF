
#' Generate simple surveillance report
#'
#' @param validation_results Validation results returned by validate_surveillance().
#' @param deployment_results Optional deployment results returned by simulate_digital_twin().
#' @export
generate_surveillance_report <- function(validation_results,
                                         deployment_results = NULL) {
  cat("\nCRBHSF Surveillance Report\n")
  cat("==========================\n\n")
  print(validation_results)

  if (!is.null(deployment_results)) {
    cat("\nDigital-Twin Deployment Summary\n")
    cat("--------------------------------\n")
    print(deployment_results)
  }

  invisible(list(
    validation = validation_results,
    deployment = deployment_results
  ))
}

