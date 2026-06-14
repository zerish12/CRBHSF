usethis::use_data_raw()

dir.create("data-raw", showWarnings = FALSE)

writeLines('
set.seed(123)

example_surveillance <- tibble::tibble(
  provider = rep(paste0("P", 1:20), each = 12),
  month = rep(1:12, times = 20),
  n = sample(80:200, 240, replace = TRUE),
  y = rbinom(240, n, prob = runif(240, 0.65, 0.95)),
  anomaly = rbinom(240, 1, 0.08),
  corruption = rbinom(240, 1, 0.04),
  cyber = rbinom(240, 1, 0.03),
  missing = rbinom(240, 1, 0.02)
)

usethis::use_data(example_surveillance, overwrite = TRUE)
', "data-raw/example_surveillance.R")
