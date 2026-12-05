# =============================================================
#  Lab 4. Random Walk
#  Goal: observe what a simple random rule produces (spreading out, returning to zero).
# =============================================================
source("R/simulations.R")

paths <- sim_random_walk(steps = 500, walkers = 8, seed = 4)
plot_random_walk(paths)

# Where do 1,000 walkers end up?
many <- sim_random_walk(steps = 400, walkers = 1000, seed = 5)
final <- many[nrow(many), ]
hist(final, breaks = 30, col = "lightsteelblue", border = "white",
     main = "Position after 400 steps", xlab = "Final position")
sd(final)
sqrt(400)      # theoretical standard deviation: sqrt(number of steps)

# -------------------------------------------------------------
# Think about it
#  Q1. The average position is near 0, so why are individual paths far from 0?
#  Q2. What happens with p_up = 0.55? (Think: stock prices, gambling)
#
# Challenge
#  TODO: Out of 1,000 walkers, what share reach +20 at least once within 400 steps?
#        Hint: apply(many, 2, max)
# -------------------------------------------------------------
