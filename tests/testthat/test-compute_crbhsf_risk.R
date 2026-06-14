test_that("risk score stays within bounds", {

  df <- data.frame(
    risk_bayes = c(0.1, 0.5, 0.9),
    latent_trust = c(0.9, 0.5, 0.2)
  )

  out <- compute_crbhsf_risk(df)

  expect_true(all(out$risk_crbhsf >= 0))
  expect_true(all(out$risk_crbhsf <= 1))

})
