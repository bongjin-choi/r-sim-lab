# =============================================================
#  Lab 3. Estimating pi with the Monte Carlo method
#  Goal: understand how random points can estimate areas and constants.
#  Idea: unit square area = 1, quarter circle area = pi/4
#        → (share of points inside the quarter circle) × 4 ≈ pi
# =============================================================
source("R/simulations.R")

res <- sim_pi(n = 5000, seed = 3)
res$estimate
plot_pi(res)

# How does the estimate change as we add points?
res_big <- sim_pi(n = 100000, seed = 3)
plot(res_big$running, type = "l", log = "x", ylim = c(2.5, 3.8),
     xlab = "Number of points", ylab = "Estimate of pi", main = "More points, closer to pi")
abline(h = pi, col = "firebrick", lty = 2, lwd = 2)

# -------------------------------------------------------------
# Think about it
#  Q1. Roughly how many points do you need to get 3.14 right?
#  Q2. What are the strengths and weaknesses of this method?
#
# Challenge
#  TODO: Use the same idea to estimate the area under y = x^2 for 0 ≤ x ≤ 1. (Answer: 1/3)
# -------------------------------------------------------------
