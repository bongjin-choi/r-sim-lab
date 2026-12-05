# Run: Rscript tests/test_simulations.R   (from the repo root)
library(testthat)
source("R/simulations.R")

test_that("coin flips: output size and proportion range", {
  df <- sim_coin_flips(500, 0.5, seed = 1)
  expect_equal(nrow(df), 500)
  expect_true(all(df$running_prop >= 0 & df$running_prop <= 1))
  expect_equal(tail(sim_coin_flips(50000, 0.3, seed = 1)$running_prop, 1), 0.3, tolerance = 0.01)
})

test_that("same seed gives same result (reproducibility)", {
  expect_identical(sim_clt(10, 100, "dice", seed = 42), sim_clt(10, 100, "dice", seed = 42))
})

test_that("CLT: sd of sample means ≈ sigma / sqrt(n)", {
  m <- sim_clt(25, 4000, "exponential", seed = 2)
  expect_equal(mean(m), 1, tolerance = 0.03)
  expect_equal(sd(m), 1 / 5, tolerance = 0.03)
})

test_that("Monte Carlo estimate of pi", {
  expect_equal(sim_pi(200000, seed = 3)$estimate, pi, tolerance = 0.01)
})

test_that("random walk: starts at 0 and moves one step at a time", {
  w <- sim_random_walk(100, 3, seed = 4)
  expect_equal(dim(w), c(101, 3))
  expect_true(all(w[1, ] == 0))
  expect_true(all(abs(diff(w)) == 1))
})

test_that("95% CI coverage ≈ 0.95", {
  ci <- sim_conf_intervals(2000, seed = 5)
  expect_equal(mean(ci$covers), 0.95, tolerance = 0.015)
})

test_that("birthday problem: formula and simulation agree", {
  expect_equal(birthday_exact(23), 0.5073, tolerance = 1e-3)
  expect_equal(birthday_exact(366), 1)
  expect_equal(sim_birthday(23, 20000, seed = 6), birthday_exact(23), tolerance = 0.015)
})

test_that("Monty Hall: switch 2/3, stay 1/3", {
  last <- tail(sim_monty_hall(20000, seed = 7), 1)
  expect_equal(last$switch_rate, 2/3, tolerance = 0.015)
  expect_equal(last$stay_rate, 1/3, tolerance = 0.015)
})
