# =============================================================
#  Lab 5. What a confidence interval really means
#  Goal: use simulation to understand what "95% confidence" actually guarantees.
# =============================================================
source("R/simulations.R")

ci <- sim_conf_intervals(n_intervals = 100, sample_size = 25, mu = 50, seed = 6)
head(ci)
mean(ci$covers)          # share of intervals that contain the true mean (50)
plot_conf_intervals(ci, mu = 50)

# What about 90% intervals?
ci90 <- sim_conf_intervals(level = 0.90, seed = 6)
plot_conf_intervals(ci90, mu = 50, level = 0.90)

# -------------------------------------------------------------
# Think about it
#  Q1. Were the red intervals (the ones that missed) calculated wrong?
#  Q2. If the sample size goes from 25 to 100, what happens to interval length and coverage?
#  Q3. Why is "there's a 95% chance the true mean is in this interval" not quite right?
#
# Challenge
#  TODO: With n_intervals = 1000, build a table comparing coverage and average
#        interval length (upper - lower) for 90%, 95%, and 99%.
# -------------------------------------------------------------
