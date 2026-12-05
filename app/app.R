# =============================================================
#  R Simulation Lab — interactive app (Shiny)
#  Run from the repo folder:  shiny::runApp("app")   or  source("run_app.R")
# =============================================================
library(shiny)

# Find the functions file whether we run from app/ or from the repo root
sim_file <- if (file.exists("../R/simulations.R")) "../R/simulations.R" else "R/simulations.R"
source(sim_file)

seed_input <- function(id) numericInput(id, "Random seed (same value = same result)", 2026, min = 1)
note <- function(...) div(class = "note", ...)

ui <- fluidPage(
  tags$head(tags$style(HTML("
    body { font-family: system-ui, -apple-system, 'Segoe UI', sans-serif; }
    .note { background:#f3f6fa; border-left:4px solid #4682b4; padding:10px 14px;
            margin:10px 0; border-radius:4px; }
    .stat { font-size:1.2em; font-weight:600; margin:8px 0; }
  "))),
  titlePanel("🎲 R Simulation Lab"),
  navlistPanel(widths = c(2, 10),

    tabPanel("1. Law of Large Numbers",
      sidebarLayout(
        sidebarPanel(
          sliderInput("lln_n", "Number of flips", 10, 20000, 1000, step = 10),
          sliderInput("lln_p", "Probability of heads p", 0, 1, 0.5, step = 0.05),
          seed_input("lln_seed")),
        mainPanel(plotOutput("lln_plot"), uiOutput("lln_stat"),
          note("Raise the number of flips from 10 to 20,000. The share of heads settles near p.")))),

    tabPanel("2. Central Limit Theorem",
      sidebarLayout(
        sidebarPanel(
          selectInput("clt_dist", "Population distribution",
            c("Uniform" = "uniform", "Exponential" = "exponential",
              "Skewed (chi-squared)" = "skewed", "Dice" = "dice")),
          sliderInput("clt_n", "Sample size n", 1, 100, 5),
          sliderInput("clt_reps", "Repetitions", 200, 5000, 2000, step = 100),
          seed_input("clt_seed")),
        mainPanel(plotOutput("clt_plot"),
          note("n = 1 shows the population itself. Increase n and any distribution turns bell-shaped.")))),

    tabPanel("3. Monte Carlo π",
      sidebarLayout(
        sidebarPanel(
          sliderInput("pi_n", "Number of points", 100, 50000, 2000, step = 100),
          seed_input("pi_seed")),
        mainPanel(plotOutput("pi_plot", height = "520px"),
          note("Share of blue points (inside the circle) × 4 ≈ π. Does it get more accurate with more points?")))),

    tabPanel("4. Random Walk",
      sidebarLayout(
        sidebarPanel(
          sliderInput("rw_steps", "Steps", 10, 2000, 500),
          sliderInput("rw_walkers", "Walkers", 1, 20, 6),
          sliderInput("rw_p", "Probability of stepping up", 0.3, 0.7, 0.5, step = 0.01),
          seed_input("rw_seed")),
        mainPanel(plotOutput("rw_plot"),
          note("Nudge the probability away from 0.5 and every path drifts to one side.")))),

    tabPanel("5. Confidence Intervals",
      sidebarLayout(
        sidebarPanel(
          sliderInput("ci_k", "Number of intervals", 20, 200, 100),
          sliderInput("ci_n", "Sample size", 5, 200, 25),
          selectInput("ci_level", "Confidence level", c("90%" = 0.90, "95%" = 0.95, "99%" = 0.99), 0.95),
          seed_input("ci_seed")),
        mainPanel(plotOutput("ci_plot", height = "560px"),
          note("Red intervals missed the true mean (dashed line). Is the coverage close to the confidence level?")))),

    tabPanel("6. Birthday Problem",
      sidebarLayout(
        sidebarPanel(
          sliderInput("bd_k", "Number of people k", 2, 80, 23),
          sliderInput("bd_reps", "Repetitions", 500, 10000, 3000, step = 500),
          seed_input("bd_seed")),
        mainPanel(plotOutput("bd_plot"), uiOutput("bd_stat")))),

    tabPanel("7. Monty Hall",
      sidebarLayout(
        sidebarPanel(
          sliderInput("mh_reps", "Games", 50, 10000, 2000, step = 50),
          seed_input("mh_seed")),
        mainPanel(plotOutput("mh_plot"), uiOutput("mh_stat"),
          note("Intuition says 50:50, but the simulation says otherwise."))))
  )
)

server <- function(input, output, session) {
  pct <- function(x) sprintf("%.1f%%", 100 * x)

  lln <- reactive(sim_coin_flips(input$lln_n, input$lln_p, input$lln_seed))
  output$lln_plot <- renderPlot(plot_coin_flips(lln(), input$lln_p))
  output$lln_stat <- renderUI(div(class = "stat",
    sprintf("Final share of heads: %.4f  (error %.4f)",
            tail(lln()$running_prop, 1), abs(tail(lln()$running_prop, 1) - input$lln_p))))

  output$clt_plot <- renderPlot({
    m <- sim_clt(input$clt_n, input$clt_reps, input$clt_dist, input$clt_seed)
    plot_clt(m, input$clt_n, input$clt_dist)
  })

  output$pi_plot <- renderPlot(plot_pi(sim_pi(input$pi_n, input$pi_seed)))

  output$rw_plot <- renderPlot(plot_random_walk(
    sim_random_walk(input$rw_steps, input$rw_walkers, input$rw_p, input$rw_seed)))

  output$ci_plot <- renderPlot({
    lv <- as.numeric(input$ci_level)
    ci <- sim_conf_intervals(input$ci_k, input$ci_n, level = lv, seed = input$ci_seed)
    plot_conf_intervals(ci, mu = 50, level = lv)
  })

  output$bd_plot <- renderPlot({
    plot_birthday(max_k = 80, reps = 400, seed = input$bd_seed)
    abline(v = input$bd_k, col = "darkgreen", lwd = 2)
  })
  output$bd_stat <- renderUI(div(class = "stat", sprintf(
    "With %d people — simulation: %s,  exact formula: %s", input$bd_k,
    pct(sim_birthday(input$bd_k, input$bd_reps, input$bd_seed)), pct(birthday_exact(input$bd_k)))))

  mh <- reactive(sim_monty_hall(input$mh_reps, input$mh_seed))
  output$mh_plot <- renderPlot(plot_monty_hall(mh()))
  output$mh_stat <- renderUI({
    last <- tail(mh(), 1)
    div(class = "stat", sprintf("Switch win rate: %s   |   Stay win rate: %s",
                                pct(last$switch_rate), pct(last$stay_rate)))
  })
}

shinyApp(ui, server)
