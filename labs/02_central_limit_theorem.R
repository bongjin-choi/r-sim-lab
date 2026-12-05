# =============================================================
#  Lab 2. Central Limit Theorem
#  Goal: see that sample means become bell-shaped (normal) whatever the population looks like.
# =============================================================
source("R/simulations.R")

# Step 1: What does the population look like? (exponential — skewed to one side)
hist(draw_population(10000, "exponential"), breaks = 50,
     main = "Population: exponential", col = "grey80", border = "white")

# Step 2: 2,000 sample means with sample size n = 2
m2 <- sim_clt(sample_size = 2, dist = "exponential", seed = 10)
plot_clt(m2, 2, "exponential")

# Step 3: What about n = 30?
m30 <- sim_clt(sample_size = 30, dist = "exponential", seed = 10)
plot_clt(m30, 30, "exponential")

# Step 4: Is the SD of the sample means (standard error) close to sigma / sqrt(n)?
sd(m30)
1 / sqrt(30)     # an exponential(rate = 1) has standard deviation 1

# -------------------------------------------------------------
# Think about it
#  Q1. Try dist = "uniform", "skewed", "dice". Which becomes bell-shaped fastest?
#  Q2. If you make n four times bigger, how does the spread (sd) of the sample means change?
#
# Challenge
#  TODO: For n = 1, 5, 10, 30, 100, compute sd(sample means), put them in a table,
#        and plot them against 1/sqrt(n).
# -------------------------------------------------------------
