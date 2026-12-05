# =============================================================
#  Lab 6. Birthday Problem
#  Goal: check a counterintuitive probability with simulation and an exact formula.
# =============================================================
source("R/simulations.R")

# In a class of 23, what's the chance two people share a birthday?
sim_birthday(k = 23, seed = 7)   # simulation
birthday_exact(23)               # exact formula

plot_birthday(max_k = 60, seed = 7)

# -------------------------------------------------------------
# Think about it
#  Q1. How many people do you need to pass 90%? Guess first, then check.
#  Q2. Why is "someone shares MY birthday" so much less likely?
#
# Challenge
#  TODO: Simulate the chance that someone among k people shares YOUR birthday,
#        and compare it with the formula 1 - (364/365)^(k-1).
# -------------------------------------------------------------
