# =============================================================
#  Lab 1. Law of Large Numbers — flipping coins
#  Goal: see that relative frequency approaches probability as trials grow.
#  Setup: open the project (r-sim-lab.Rproj) and run the lines one at a time.
# =============================================================
source("R/simulations.R")

# Step 1: Flip a coin 10 times. Is the share of heads exactly 0.5?
small <- sim_coin_flips(n = 10, seed = 1)
small
tail(small$running_prop, 1)

# Step 2: Now 10,000 times!
big <- sim_coin_flips(n = 10000, seed = 1)
tail(big$running_prop, 1)
plot_coin_flips(big)

# Step 3: A bent coin (heads probability 0.3)
bent <- sim_coin_flips(n = 10000, p = 0.3, seed = 2)
plot_coin_flips(bent, p = 0.3)

# -------------------------------------------------------------
# Think about it
#  Q1. Change the seed and rerun several times. How different are the first few dozen flips?
#  Q2. After flip 1,000, how often does the share drift more than 0.05 away from 0.5?
#  Q3. "Five heads in a row, so tails is due next." Is that right?
#
# Challenge
#  TODO: Instead of a coin, roll a die (1-6) and check whether the share of 6s
#        approaches 1/6, using sample() and cumsum().
# -------------------------------------------------------------
