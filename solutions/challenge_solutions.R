# =============================================================
#  Example solutions to the challenges (for teachers)
#  Let students try on their own first!
#  Note: leave this folder out if you hand out a separate student copy.
# =============================================================
source("R/simulations.R")
set.seed(2026)

# --- Lab 1: share of 6s on a die -----------------------
rolls <- sample(1:6, 10000, replace = TRUE)
prop6 <- cumsum(rolls == 6) / seq_along(rolls)
plot(prop6, type = "l", log = "x", ylab = "Share of 6s", xlab = "Rolls")
abline(h = 1/6, col = "firebrick", lty = 2)

# --- Lab 2: standard error by sample size -----------------------------
ns  <- c(1, 5, 10, 30, 100)
sds <- sapply(ns, function(n) sd(sim_clt(n, 3000, "exponential")))
data.frame(n = ns, sd_simulated = sds, sd_theory = 1 / sqrt(ns))
plot(ns, sds, log = "x", pch = 19, xlab = "n", ylab = "sd of sample means")
curve(1 / sqrt(x), add = TRUE, col = "firebrick")

# --- Lab 3: area under y = x^2 --------------------------------
x <- runif(100000); y <- runif(100000)
mean(y <= x^2)        # ≈ 1/3

# --- Lab 4: share reaching +20 ------------------------------------
many <- sim_random_walk(400, 1000)
mean(apply(many, 2, max) >= 20)   # theory ≈ 2 * P(Z ≥ 1) ≈ 0.32

# --- Lab 5: comparing confidence levels ------------------------------------
do.call(rbind, lapply(c(0.90, 0.95, 0.99), function(lv) {
  ci <- sim_conf_intervals(1000, level = lv)
  data.frame(level = lv, coverage = mean(ci$covers),
             avg_length = mean(ci$upper - ci$lower))
}))

# --- Lab 6: someone sharing MY birthday ---------------------------
same_as_me <- function(k, reps = 5000)
  mean(replicate(reps, any(sample(1:365, k - 1, replace = TRUE) == 1)))
k <- 23
c(simulation = same_as_me(k), formula = 1 - (364/365)^(k - 1))

# --- Lab 7: Monty Hall with many doors ---------------------------
monty_hall_n <- function(n_doors, switch_door) {
  car <- sample(n_doors, 1); choice <- sample(n_doors, 1)
  # The host opens every door except the player's pick and one other (the car, or a random door)
  others <- setdiff(seq_len(n_doors), choice)
  remaining <- if (car != choice) car else others[sample.int(length(others), 1)]
  if (switch_door) choice <- remaining
  choice == car
}
c(stay   = mean(replicate(5000, monty_hall_n(100, FALSE))),   # ≈ 0.01
  switch = mean(replicate(5000, monty_hall_n(100, TRUE))))    # ≈ 0.99
