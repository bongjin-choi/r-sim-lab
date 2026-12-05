# =============================================================
#  Lab 7. Monty Hall Problem
#  Goal: verify a counterintuitive conditional probability result by simulation.
#  Setup: a car is behind one of 3 doors. You pick one; the host opens another door
#         that hides a goat. Now: switch, or stay?
# =============================================================
source("R/simulations.R")

# Play a single round first
monty_hall_once(switch_door = TRUE)
monty_hall_once(switch_door = FALSE)

games <- sim_monty_hall(reps = 3000, seed = 8)
tail(games, 1)
plot_monty_hall(games)

# -------------------------------------------------------------
# Think about it
#  Q1. Did the result match what you predicted before running it?
#  Q2. Why does switching win 2/3 of the time? (Hint: how likely is your first pick to be right?)
#
# Challenge
#  TODO: What if there were 100 doors and the host opened 98? Modify monty_hall_once()
#        so it takes the number of doors as an argument, and check.
# -------------------------------------------------------------
