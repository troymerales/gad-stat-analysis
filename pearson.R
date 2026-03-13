install.packages("Hmisc")

library(Hmisc)

cor(data[, c("ROE", "ROA", "SP", "ENV")], method = "pearson")
