# ==========================================
# PROJECT 2: STATISTICAL RISK ANALYSIS
# 01 - Insurance Claims Simulation
# ==========================================

# 1. Set simulation parameters

set.seed(123)

portfolio_size <- 1000
claim_rate <- 0.20
mean_severity <- 1500
n_simulations <- 10000

# 2. Simulate annual aggregate claims

annual_losses <- replicate(n_simulations, {
  
  # Number of claims follows a Poisson distribution
  n_claims <- rpois(
    1,
    lambda = portfolio_size * claim_rate
  )
  
  # Claim severity follows an exponential distribution
  if (n_claims == 0) {
    0
  } else {
    sum(rexp(n_claims, rate = 1 / mean_severity))
  }
})

# 3. Calculate risk indicators

mean_loss <- mean(annual_losses)
median_loss <- median(annual_losses)
sd_loss <- sd(annual_losses)

cat("Mean annual loss:", mean_loss, "euros\n")
cat("Median annual loss:", median_loss, "euros\n")
cat("Standard deviation:", sd_loss, "euros\n")

# 4. Visualize annual aggregate losses

hist(
  annual_losses,
  breaks = 50,
  col = "skyblue",
  border = "white",
  main = "Distribution of Annual Aggregate Losses",
  xlab = "Annual losses (euros)",
  ylab = "Frequency"
)

# 5. Add the mean loss

abline(
  v = mean_loss,
  col = "red",
  lwd = 2,
  lty = 2
)

# 6. VALUE AT RISK (VaR)

VaR_95 <- quantile(annual_losses, 0.95)

VaR_99 <- quantile(annual_losses, 0.99)

cat("VaR 95%:", VaR_95, "euros\n")
cat("VaR 99%:", VaR_99, "euros\n")


# 7. EXPECTED SHORTFALL (ES)

ES_95 <- mean(annual_losses[annual_losses >= VaR_95])

ES_99 <- mean(annual_losses[annual_losses >= VaR_99])

cat("Expected Shortfall 95%:", ES_95, "euros\n")
cat("Expected Shortfall 99%:", ES_99, "euros\n") 

# ==========================================
# 8. RISK SUMMARY TABLE
# ==========================================

risk_summary <- data.frame(
  Indicator = c(
    "Mean Annual Loss",
    "Median Annual Loss",
    "Standard Deviation",
    "VaR 95%",
    "VaR 99%",
    "ES 95%",
    "ES 99%"
  ),
  
  Value_EUR = c(
    mean_loss,
    median_loss,
    sd_loss,
    as.numeric(VaR_95),
    as.numeric(VaR_99),
    ES_95,
    ES_99
  )
)

print(risk_summary)

write.csv(
  risk_summary,
  "reports/risk_summary.csv",
  row.names = FALSE
)

# ==========================================
# 9. RISK THRESHOLDS VISUALIZATION
# ==========================================

hist(
  annual_losses,
  breaks = 50,
  col = "skyblue",
  border = "white",
  main = "Annual Loss Distribution and Risk Thresholds",
  xlab = "Annual losses (euros)",
  ylab = "Frequency"
)

abline(v = mean_loss, col = "blue", lwd = 2, lty = 2)
abline(v = VaR_95, col = "orange", lwd = 2, lty = 2)
abline(v = VaR_99, col = "red", lwd = 2, lty = 2)

legend(
  "topright",
  legend = c("Mean Loss", "VaR 95%", "VaR 99%"),
  col = c("blue", "orange", "red"),
  lty = 2,
  lwd = 2
)

# Save the figure

png(
  "figures/risk_thresholds.png",
  width = 1200,
  height = 800,
  res = 120
)

hist(
  annual_losses,
  breaks = 50,
  col = "skyblue",
  border = "white",
  main = "Annual Loss Distribution and Risk Thresholds",
  xlab = "Annual losses (euros)",
  ylab = "Frequency"
)

abline(v = mean_loss, col = "blue", lwd = 2, lty = 2)
abline(v = VaR_95, col = "orange", lwd = 2, lty = 2)
abline(v = VaR_99, col = "red", lwd = 2, lty = 2)

legend(
  "topright",
  legend = c("Mean Loss", "VaR 95%", "VaR 99%"),
  col = c("blue", "orange", "red"),
  lty = 2,
  lwd = 2
)

dev.off()