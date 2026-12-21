# ==========================================
# 04 - RISK STABILITY VISUALIZATION
# ==========================================

# Reuse stability_results from script 03

matplot(
  stability_results$Simulations,
  stability_results[, c("VaR_95", "VaR_99")],
  type = "b",
  pch = c(16, 17),
  lty = c(1, 2),
  col = c("orange", "red"),
  xlab = "Number of simulations",
  ylab = "Value at Risk (euros)",
  main = "VaR Stability Analysis"
)

legend(
  "bottomright",
  legend = c("VaR 95%", "VaR 99%"),
  col = c("orange", "red"),
  pch = c(16, 17),
  lty = c(1, 2)
)

# Save figure

png(
  "figures/var_stability.png",
  width = 1200,
  height = 800,
  res = 120
)

matplot(
  stability_results$Simulations,
  stability_results[, c("VaR_95", "VaR_99")],
  type = "b",
  pch = c(16, 17),
  lty = c(1, 2),
  col = c("orange", "red"),
  xlab = "Number of simulations",
  ylab = "Value at Risk (euros)",
  main = "VaR Stability Analysis"
)

legend(
  "bottomright",
  legend = c("VaR 95%", "VaR 99%"),
  col = c("orange", "red"),
  pch = c(16, 17),
  lty = c(1, 2)
)

dev.off()
