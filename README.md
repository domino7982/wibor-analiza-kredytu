# WIBOR 3M — Mortgage Credit Simulation & Analysis (2016–2026)

## Project Overview
This project analyzes 10 years of WIBOR 3M data (May 2016 – May 2026) 
and simulates how the same mortgage loan played out differently depending 
on when it was taken out. The analysis combines SQL, Python, and statistical 
methods to draw real economic conclusions.

## Assumptions & Limitations
The model assumes monthly WIBOR updates, while in practice Polish banks 
update variable rates every 3 months. This simplification does not affect 
the overall conclusions but may slightly overstate rate volatility 
in transition periods.

## Business Question
*"How much did the timing of taking a mortgage really matter 
in Poland between 2016 and 2026?"*

## Tools & Technologies
- **PostgreSQL** — data extraction and initial analysis
- **Python** — simulation, visualization, statistics
- **pandas** — data manipulation and time series preparation
- **matplotlib** — data visualization
- **scipy** — statistical analysis (Pearson correlation)
- **Google Colab** — development environment

## Key Findings

### 1. Interest Rate Volatility
2022 was the highest interest rate risk year in the entire decade.
Standard deviation of WIBOR reached 1.53 vs 0.00 in 2017 and 2019.

### 2. The Cost of Timing
Three people took the same mortgage (PLN 500,000, 20 years, 2% margin):

| Start year | Interest paid (to May 2026) | Ratio |
|---|---|---|
| 2016 | PLN 205,128 | 1.10 |
| 2020 | PLN 167,931 | 1.81 |
| 2022 | PLN 150,948 | 3.08 |

The 2022 borrower paid 3x more in interest than capital repaid 
after 4 years of regular payments.

### 3. Fixed vs Variable Rate
A fixed rate mortgage at 8% (2020) cost ~PLN 55,000 more in interest 
by May 2026 compared to a variable rate — but the monthly payment 
never changed. The variable rate borrower experienced a 72% payment 
increase in just two years (PLN 2,596 → PLN 4,477).

### 4. Pearson Correlation
Correlation between WIBOR and monthly payment: **r = 0.9994 (p < 0.001)**
WIBOR explains 99.94% of monthly payment variability.

### 5. Sensitivity Analysis
A WIBOR increase from 0.5% to 7.5% results in:
- Monthly payment higher by PLN 2,011 (+76%)
- Total loan cost higher by PLN 483,000
- Total repayment exceeds twice the borrowed capital

## Project Structure
```
wibor-analiza-kredytu/
├── README.md
├── wibor_dane.csv          # Monthly WIBOR 3M data
├── wibor_analiza.ipynb     # Full analysis notebook
└── wibor_queries.sql       # PostgreSQL queries
```




## Author
**Dominik Cyrankowski**  
[LinkedIn](https://www.linkedin.com/in/dominik-cyrankowski-a47403302/) | [GitHub](https://github.com/dcyrankowski)

