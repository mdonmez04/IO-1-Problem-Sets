library(dplyr)
library(lmtest)      # for coeftest()
library(sandwich)    # for vcovHC()
# 1. Load dataset (df will be available after this line)
source("readdata.R")

# 2. Construct outside option share per market-period
df <- df %>%
  group_by(market, period) %>%
  mutate(outside_share = 1 - sum(market_share)) %>%
  ungroup()

# 3. Construct dependent variable u = log(s_jt) - log(s_0t)
# Drop zero shares to avoid log(0)
df <- df %>%
  filter(market_share > 0, outside_share > 0) %>%
  mutate(u = log(market_share) - log(outside_share))

# 4. OLS regression
ols_fit <- lm(u ~ price + calories + organic, data = df)

# 5. Output results
cat("\n=== OLS with robust SEs ===\n")
print(coeftest(ols_fit, vcov. = vcovHC(ols_fit, type = "HC1")))

cat("\n=== Standard OLS summary ===\n")
print(summary(ols_fit))