
library(readr) 
df <- read.csv("PS1_data.csv", check.names = FALSE)
col_product <- "product_id"   # product identifier (j)
col_market  <- "market"    # market identifier (e.g., city)
col_period  <- "period"       # time/period index (t)
col_price   <- "price"        # p_jt
col_cal     <- "calories"     # x_jt characteristic 1
col_org     <- "organic"      # x_jt characteristic 2 (0/1)

names(df)