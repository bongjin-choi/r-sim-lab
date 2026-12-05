# 🎲 R Simulation Lab

A small teaching program where students **run their own simulations in R** to experience the core ideas of probability and statistics.
Before memorizing formulas, students run an experiment thousands of times on the computer and get the "oh, *that's* why!" moment first.

![Simulation preview](docs/preview.png)

## What's inside

| # | Experiment | Concept | Lab file |
|---|------------|---------|----------|
| 1 | Flipping coins | Law of Large Numbers | `labs/01_law_of_large_numbers.R` |
| 2 | Distribution of sample means | Central Limit Theorem, standard error | `labs/02_central_limit_theorem.R` |
| 3 | Estimating π with random points | Monte Carlo method | `labs/03_monte_carlo_pi.R` |
| 4 | The drunkard's walk | Random walks, accumulating variance | `labs/04_random_walk.R` |
| 5 | Building 100 confidence intervals | Interpreting confidence intervals correctly | `labs/05_confidence_intervals.R` |
| 6 | Birthday problem | Complements, counterintuitive probability | `labs/06_birthday_problem.R` |
| 7 | Monty Hall problem | Conditional probability | `labs/07_monty_hall.R` |

Every lab follows the same pattern: **① run along → ② think about it (questions) → ③ challenge (TODO)**.

## Getting started

1. Install [R](https://cran.r-project.org/) and [RStudio](https://posit.co/download/rstudio-desktop/).
2. Get this repository:
   - Click the green **Code → Download ZIP** button and unzip it, or
   - `git clone https://github.com/<username>/r-sim-lab.git`
3. Double-click **`r-sim-lab.Rproj`** inside the folder to open it in RStudio (this sets the working directory for you).
4. Open `labs/01_law_of_large_numbers.R` and run it line by line with `Ctrl + Enter` (Mac: `Cmd + Enter`).

> The labs use **base R only**, so no extra packages are needed.

## Interactive app (play with sliders)

A Shiny app lets students experiment by moving sliders instead of editing code.

```r
source("run_app.R")      # installs the shiny package automatically the first time
```

It works well on a projector in class, paired with questions like "What happens if we make the sample bigger?"

## Folder layout

```
r-sim-lab/
├── R/simulations.R          # all simulation and plotting functions (base R)
├── labs/                    # 7 student worksheets
├── app/app.R                # Shiny interactive app
├── run_app.R                # script to launch the app
├── solutions/               # example challenge solutions (for teachers)
├── tests/                   # automated tests (testthat)
└── .github/workflows/       # runs the tests automatically on GitHub
```

## Functions at a glance

Every simulation function takes a `seed` argument. When the whole class uses the same seed, everyone sees **the same result**, which makes discussion easier.

```r
source("R/simulations.R")
sim_coin_flips(n = 1000, p = 0.5, seed = 1)        |> plot_coin_flips()
sim_clt(sample_size = 30, dist = "exponential")    # dist: uniform / exponential / skewed / dice
sim_pi(n = 5000)$estimate
sim_random_walk(steps = 500, walkers = 5)          |> plot_random_walk()
sim_conf_intervals(n_intervals = 100, level = 0.95)|> plot_conf_intervals()
sim_birthday(k = 23);  birthday_exact(23)
sim_monty_hall(reps = 3000)                        |> plot_monty_hall()
```

## For teachers

- **Suggested order:** 1 → 2 → 5 for the path to statistical inference; use 3, 4, 6, and 7 any time to spark interest.
- **Handing out to students:** distribute a copy without the `solutions/` folder, for example through GitHub Classroom or a separate repository.
- **Adding an experiment:** add `sim_*()` and `plot_*()` functions to `R/simulations.R`, a worksheet to `labs/`, and a test to `tests/`.
- **Running the tests:** `Rscript tests/test_simulations.R`

## License

MIT — feel free to use it in class, adapt it, and share it.
