# ==========================================
# 03 - MONTE CARLO SIMULATION STABILITY
# ==========================================

set.seed(123)

portfolio_size <- 1000
claim_rate <- 0.20
mean_severity <- 1500

simulation_sizes <- c(1000, 5000, 10000, 50000)

stability_results <- data.frame()

for (n in simulation_sizes) {
  
  annual_losses <- replicate(n, {
    
    n_claims <- rpois(
      1,
      lambda = portfolio_size * claim_rate
    )
    
    if (n_claims == 0) {
      0
    } else {
      sum(rexp(n_claims, rate = 1 / mean_severity))
    }
  })
  
  result <- data.frame(
    Simulations = n,
    Mean_Loss = mean(annual_losses),
    VaR_95 = as.numeric(quantile(annual_losses, 0.95)),
    VaR_99 = as.numeric(quantile(annual_losses, 0.99))
  )
  
  stability_results <- rbind(stability_results, result)
}

print(stability_results)

write.csv(
  stability_results,
  "reports/stability_results.csv",
  row.names = FALSE
)