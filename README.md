# Statistical Risk Analysis & Monte Carlo Simulation

## 1. Project Overview

This project explores statistical risk modeling through Monte Carlo simulation, using a simplified insurance portfolio as a case study.

The main objective is to model annual aggregate insurance losses, estimate risk measures, and investigate how changes in claim frequency and simulation size affect risk estimates.

The analysis was conducted using R and RStudio.

**Important:** This is a simulation-based academic project. The portfolio parameters are hypothetical assumptions and do not represent observed data from a real insurance company.

## 2. Research Objectives

- Simulate insurance claim frequencies using the Poisson distribution.
- Model individual claim severities using the exponential distribution.
- Estimate annual aggregate losses.
- Calculate Value at Risk (VaR) at the 95% and 99% confidence levels.
- Estimate Expected Shortfall (ES).
- Perform sensitivity analysis on claim frequency.
- Examine the numerical stability of Monte Carlo estimates.

## 3. Simulation Assumptions

The model uses the following hypothetical parameters:

| Parameter | Value |
|:---|---:|
| Portfolio size | 1,000 policyholders |
| Annual claim frequency per policyholder | 0.20 |
| Mean claim severity | €1,500 |
| Number of simulations | 10,000 |
| Simulation method | Monte Carlo |

### Probability Distributions

**Claim frequency: Poisson distribution**

The annual number of claims follows:

N ~ Poisson(λ)

where λ = 1,000 × 0.20 = 200.

**Claim severity: Exponential distribution**

Individual claim amounts follow an exponential distribution with a mean of €1,500.

The annual aggregate loss is calculated as the sum of all individual claim amounts during the simulated year.

## 4. Tools and Technologies

- R
- RStudio
- Base R statistical functions
- Monte Carlo simulation
- Probability distributions
- Statistical visualization

## 5. Methodology

The project follows four main analytical stages:

1. Insurance claim frequency and severity simulation.
2. Risk measurement using VaR and Expected Shortfall.
3. Sensitivity analysis under different claim frequency assumptions.
4. Simulation stability analysis using different Monte Carlo sample sizes.

## 6. Main Risk Results

Based on 10,000 simulated annual outcomes:

| Risk Indicator | Estimated Value |
|:---|---:|
| Mean annual loss | €299,400.50 |
| Median annual loss | €298,652.70 |
| Standard deviation | €29,469.29 |
| VaR 95% | €349,048.70 |
| VaR 99% | €372,138.90 |
| Expected Shortfall 95% | €363,234.50 |
| Expected Shortfall 99% | €383,098.20 |

The estimated mean annual loss is close to the theoretical expected aggregate loss of €300,000.

Expected Shortfall measures the average simulated loss beyond the corresponding empirical VaR threshold.

## 7. Sensitivity Analysis

The claim frequency was varied to examine its impact on aggregate losses.

| Annual Claim Frequency | Mean Loss (€) | VaR 95% (€) | VaR 99% (€) |
|---:|---:|---:|---:|
| 0.15 | 224,725.20 | 268,191.90 | 289,491.80 |
| 0.20 | 299,877.70 | 350,175.90 | 372,696.90 |
| 0.25 | 374,882.30 | 431,576.90 | 456,592.50 |

The results show that increasing claim frequency leads to higher expected aggregate losses and higher extreme risk estimates.

## 8. Monte Carlo Simulation Stability

The number of simulations was varied to examine the stability of the estimated risk measures.

| Number of Simulations | Mean Loss (€) | VaR 95% (€) | VaR 99% (€) |
|---:|---:|---:|---:|
| 1,000 | 297,653.10 | 346,515.60 | 366,267.60 |
| 5,000 | 299,562.50 | 349,409.40 | 372,877.60 |
| 10,000 | 300,166.00 | 350,102.90 | 373,124.90 |
| 50,000 | 299,954.20 | 351,049.40 | 372,882.40 |

The estimates fluctuate as the simulation size changes but remain relatively close to their theoretical values.

This illustrates the importance of simulation size when estimating risk measures, particularly extreme quantiles.

## 9. Visualizations

The following figures were generated:

| Figure | Description |
|:---|:---|
| `risk_thresholds.png` | Annual loss distribution with mean loss and VaR thresholds |
| `var_stability.png` | VaR estimates across different simulation sizes |

All figures are available in the `figures/` directory.

## 10. Project Structure

```text
Statistical_Risk_Analysis/
│
├── data/
│
├── scripts/
│   ├── 01_simulation_sinistres.R
│   ├── 02_sensitivity_analysis.R
│   ├── 03_simulation_stability.R
│   └── 04_risk_stability_visualization.R
│
├── figures/
│   ├── risk_thresholds.png
│   └── var_stability.png
│
├── reports/
│   ├── risk_summary.csv
│   ├── sensitivity_results.csv
│   └── stability_results.csv
│
└── README.md
```

## 11. Limitations

- The portfolio parameters are hypothetical rather than estimated from real insurance data.
- Claim frequency and severity are assumed to be independent.
- Claim severity follows an exponential distribution, which may not adequately represent real insurance loss distributions, especially their extreme tails.
- The model assumes a constant claim frequency and severity across policyholders.
- The Expected Shortfall is estimated empirically from simulated losses.
- The stability analysis uses a single simulation run for each sample size; repeated independent runs would provide a stronger assessment of Monte Carlo estimation uncertainty.

## 12. Conclusion

This project provided practical experience in actuarial risk modeling, probability distributions, Monte Carlo simulation, Value at Risk, Expected Shortfall, and sensitivity analysis using R.

It also demonstrated how simulation-based methods can support the quantitative assessment of aggregate insurance losses under explicitly defined assumptions.

## Author

**Vigni Lurich Ngarintcha Ngassam**

**Academic Interests:** Statistics, Applied Mathematics, Actuarial Science and Risk Management.

**Programming Language:** R