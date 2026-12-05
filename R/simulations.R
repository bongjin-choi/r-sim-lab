# =============================================================
#  R Simulation Lab — core functions
#  Everything uses base R only, so no extra packages are needed.
#  Usage:  source("R/simulations.R")
# =============================================================

# -------------------------------------------------------------
# 1. Law of Large Numbers
#    Flip a coin n times and watch the share of heads approach p
# -------------------------------------------------------------
sim_coin_flips <- function(n = 1000, p = 0.5, seed = NULL) {
  if (!is.null(seed)) set.seed(seed)
  stopifnot(n >= 1, p >= 0, p <= 1)
  flips <- rbinom(n, size = 1, prob = p)          # 1 = heads, 0 = tails
  data.frame(
    trial        = seq_len(n),
    flip         = flips,
    running_prop = cumsum(flips) / seq_len(n)      # share of heads so far
  )
}

plot_coin_flips <- function(df, p = 0.5) {
  plot(df$trial, df$running_prop, type = "l", col = "steelblue", lwd = 2,
       log = "x", ylim = c(0, 1),
       xlab = "Number of flips (log scale)", ylab = "Share of heads",
       main = "Law of Large Numbers: more flips, closer to p")
  abline(h = p, col = "firebrick", lty = 2, lwd = 2)
  legend("topright", c("Running share of heads", paste("True probability p =", p)),
         col = c("steelblue", "firebrick"), lty = c(1, 2), lwd = 2, bty = "n")
}

# -------------------------------------------------------------
# 2. Central Limit Theorem
#    Whatever the population looks like, sample means become
#    approximately normal when n is large
# -------------------------------------------------------------
draw_population <- function(n, dist = c("uniform", "exponential", "skewed", "dice")) {
  dist <- match.arg(dist)
  switch(dist,
    uniform     = runif(n, 0, 1),
    exponential = rexp(n, rate = 1),
    skewed      = rchisq(n, df = 2),
    dice        = sample(1:6, n, replace = TRUE)
  )
}

sim_clt <- function(sample_size = 30, reps = 2000,
                    dist = c("uniform", "exponential", "skewed", "dice"),
                    seed = NULL) {
  dist <- match.arg(dist)
  if (!is.null(seed)) set.seed(seed)
  replicate(reps, mean(draw_population(sample_size, dist)))
}

plot_clt <- function(means, sample_size, dist) {
  hist(means, breaks = 40, freq = FALSE, col = "lightsteelblue", border = "white",
       main = sprintf("Distribution of %d sample means (population: %s, n = %d)",
                      length(means), dist, sample_size),
       xlab = "Sample mean", ylab = "Density")
  curve(dnorm(x, mean(means), sd(means)), add = TRUE, col = "firebrick", lwd = 2)
  legend("topright", "Normal curve", col = "firebrick", lwd = 2, bty = "n")
}

# -------------------------------------------------------------
# 3. Estimating pi with Monte Carlo
#    Drop random points in a unit square; share inside the
#    quarter circle × 4 ≈ pi
# -------------------------------------------------------------
sim_pi <- function(n = 5000, seed = NULL) {
  if (!is.null(seed)) set.seed(seed)
  x <- runif(n); y <- runif(n)
  inside <- x^2 + y^2 <= 1
  list(
    points   = data.frame(x = x, y = y, inside = inside),
    estimate = 4 * mean(inside),
    running  = 4 * cumsum(inside) / seq_len(n)
  )
}

plot_pi <- function(res, max_points = 3000) {
  pts <- head(res$points, max_points)
  plot(pts$x, pts$y, pch = 20, cex = 0.5, asp = 1,
       col = ifelse(pts$inside, "steelblue", "orange"),
       xlab = "x", ylab = "y",
       main = sprintf("Estimate of pi = %.4f  (true pi = %.4f)", res$estimate, pi))
  curve(sqrt(1 - x^2), from = 0, to = 1, add = TRUE, lwd = 2)
}

# -------------------------------------------------------------
# 4. Random Walk
#    Each step moves +1 or -1 — the "drunkard's walk"
# -------------------------------------------------------------
sim_random_walk <- function(steps = 500, walkers = 5, p_up = 0.5, seed = NULL) {
  if (!is.null(seed)) set.seed(seed)
  moves <- matrix(ifelse(runif(steps * walkers) < p_up, 1, -1),
                  nrow = steps, ncol = walkers)
  rbind(0, apply(moves, 2, cumsum))   # first row is the starting position 0
}

plot_random_walk <- function(paths) {
  matplot(0:(nrow(paths) - 1), paths, type = "l", lty = 1, lwd = 1.5,
          col = hcl.colors(ncol(paths), "Dark 3"),
          xlab = "Step", ylab = "Position",
          main = sprintf("Paths of %d random walkers", ncol(paths)))
  abline(h = 0, lty = 2, col = "grey40")
}

# -------------------------------------------------------------
# 5. What a confidence interval really means
#    Build 100 intervals at 95% and about 95 contain the true mean
# -------------------------------------------------------------
sim_conf_intervals <- function(n_intervals = 100, sample_size = 25,
                               mu = 50, sigma = 10, level = 0.95, seed = NULL) {
  if (!is.null(seed)) set.seed(seed)
  t_crit <- qt(1 - (1 - level) / 2, df = sample_size - 1)
  res <- t(replicate(n_intervals, {
    s <- rnorm(sample_size, mu, sigma)
    m <- mean(s); se <- sd(s) / sqrt(sample_size)
    c(mean = m, lower = m - t_crit * se, upper = m + t_crit * se)
  }))
  res <- as.data.frame(res)
  res$covers <- res$lower <= mu & mu <= res$upper
  res
}

plot_conf_intervals <- function(ci, mu = 50, level = 0.95) {
  k <- nrow(ci)
  plot(NULL, xlim = range(c(ci$lower, ci$upper)), ylim = c(1, k),
       xlab = "Value", ylab = "Experiment number",
       main = sprintf("%d of %d intervals at %d%% contain the true mean",
                      sum(ci$covers), k, round(level * 100)))
  segments(ci$lower, 1:k, ci$upper, 1:k, lwd = 2,
           col = ifelse(ci$covers, "steelblue", "firebrick"))
  points(ci$mean, 1:k, pch = 20, cex = 0.6)
  abline(v = mu, lty = 2, lwd = 2)
}

# -------------------------------------------------------------
# 6. Birthday Problem
#    Chance that at least two of k people share a birthday —
#    simulation vs exact formula
# -------------------------------------------------------------
birthday_exact <- function(k) {
  if (k > 365) return(1)
  1 - prod((365 - 0:(k - 1)) / 365)
}

sim_birthday <- function(k = 23, reps = 5000, seed = NULL) {
  if (!is.null(seed)) set.seed(seed)
  mean(replicate(reps, any(duplicated(sample(1:365, k, replace = TRUE)))))
}

plot_birthday <- function(max_k = 60, reps = 1000, seed = NULL) {
  if (!is.null(seed)) set.seed(seed)
  ks <- 2:max_k
  simulated <- vapply(ks, sim_birthday, numeric(1), reps = reps)
  exact     <- vapply(ks, birthday_exact, numeric(1))
  plot(ks, simulated, pch = 20, col = "steelblue", ylim = c(0, 1),
       xlab = "Number of people k", ylab = "P(shared birthday)",
       main = "Birthday problem: just 23 people pass 50%!")
  lines(ks, exact, col = "firebrick", lwd = 2)
  abline(h = 0.5, v = 23, lty = 3, col = "grey40")
  legend("bottomright", c("Simulation", "Exact formula"),
         col = c("steelblue", "firebrick"), pch = c(20, NA), lty = c(NA, 1),
         lwd = 2, bty = "n")
}

# -------------------------------------------------------------
# 7. Monty Hall Problem
#    Is it better to switch doors or stay?
# -------------------------------------------------------------
monty_hall_once <- function(switch_door) {
  doors  <- 1:3
  car    <- sample(doors, 1)
  choice <- sample(doors, 1)
  # The host opens a door that the player didn't pick and that has no car
  can_open <- setdiff(doors, c(car, choice))
  opened   <- if (length(can_open) == 1) can_open else sample(can_open, 1)
  if (switch_door) choice <- setdiff(doors, c(choice, opened))
  choice == car
}

sim_monty_hall <- function(reps = 3000, seed = NULL) {
  if (!is.null(seed)) set.seed(seed)
  stay   <- replicate(reps, monty_hall_once(FALSE))
  switch <- replicate(reps, monty_hall_once(TRUE))
  data.frame(
    game          = seq_len(reps),
    stay_rate     = cumsum(stay) / seq_len(reps),
    switch_rate   = cumsum(switch) / seq_len(reps)
  )
}

plot_monty_hall <- function(df) {
  plot(df$game, df$switch_rate, type = "l", col = "steelblue", lwd = 2,
       ylim = c(0, 1), xlab = "Games played", ylab = "Running win rate",
       main = "Monty Hall: switch wins 2/3, stay wins 1/3")
  lines(df$game, df$stay_rate, col = "firebrick", lwd = 2)
  abline(h = c(1/3, 2/3), lty = 2, col = "grey40")
  legend("right", c("Switch", "Stay"),
         col = c("steelblue", "firebrick"), lwd = 2, bty = "n")
}
