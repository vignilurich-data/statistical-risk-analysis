# ==========================================
# 02 - SENSITIVITY ANALYSIS
# ==========================================

set.seed(123)

portfolio_size <- 1000
mean_severity <- 1500
n_simulations <- 10000

claim_rates <- c(0.15, 0.20, 0.25)

sensitivity_results <- data.frame()

for (rate in claim_rates) {
  
  annual_losses_scenario <- replicate(n_simulations, {
    
    n_claims <- rpois(
      1,
      lambda = portfolio_size * rate
    )
    
    if (n_claims == 0) {
      0
    } else {
      sum(rexp(n_claims, rate = 1 / mean_severity))
    }
  })
  
  scenario_result <- data.frame(
    Claim_Rate = rate,
    Mean_Loss = mean(annual_losses_scenario),
    VaR_95 = as.numeric(
      quantile(annual_losses_scenario, 0.95)
    ),
    VaR_99 = as.numeric(
      quantile(annual_losses_scenario, 0.99)
    )
  )
  
  sensitivity_results <- rbind(
    sensitivity_results,
    scenario_result
  )
}

print(sensitivity_results)

write.csv(
  sensitivity_results,
  "reports/sensitivity_results.csv",
  row.names = FALSE
)