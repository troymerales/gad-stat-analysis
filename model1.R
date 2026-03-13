# ==========================================
# Regression Analysis with Diagnostics
# ==========================================

install.packages("readxl")
install.packages("olsrr")
install.packages("car")
install.packages("lmtest")
install.packages("psych")

# Load libraries
library(readxl)
library(olsrr)
library(car)
library(lmtest)
library(psych)

# ------------------------------------------
# 1. Import data
# ------------------------------------------
data <- read_excel("dataset.xlsx")
summary(data)
describe(data[, c("ROE","ROA","SP","ENV","FSIZE","LEV")])[,c("mean","sd","min","max")]

# ------------------------------------------
# 2. Run regression
# ------------------------------------------
model1 <- lm(ROE ~ ENV + FSIZE + LEV, data = data)

cat("==== ORIGINAL REGRESSION ====\n")
summary(model1)

# ------------------------------------------
# 3. Multicollinearity Test (VIF)
# ------------------------------------------
cat("\n==== VIF TEST ====\n")
vif(model1)

# ------------------------------------------
# 4. Heteroskedasticity Test
# ------------------------------------------
cat("\n==== BREUSCH-PAGAN TEST ====\n")
bptest(model1)

# ------------------------------------------
# 5. Normality Test of Residuals
# ------------------------------------------
cat("\n==== SHAPIRO-WILK TEST ====\n")
shapiro.test(residuals(model1))

# ------------------------------------------
# 6. Diagnostic Plots
# ------------------------------------------
par(mfrow=c(2,2))
plot(model1)

# ------------------------------------------
# 7. Cook's Distance (Outlier Detection)
# ------------------------------------------
cooks <- cooks.distance(model1)

plot(model1, which = 4)

# Identify influential observations
outliers <- which(cooks > 4/nrow(data))

cat("\n==== INFLUENTIAL OBSERVATIONS ====\n")
print(outliers)

# ------------------------------------------
# 8. Remove Outliers
# ------------------------------------------
new_data <- data[-outliers, ]

# ------------------------------------------
# 9. Run Regression Again
# ------------------------------------------
new_model <- lm(ROE ~ ENV + FSIZE + LEV, data = new_data)

cat("\n==== REGRESSION AFTER REMOVING OUTLIERS ====\n")
summary(new_model)

# ------------------------------------------
# 10. Diagnostics Again
# ------------------------------------------
cat("\n==== VIF AFTER OUTLIER REMOVAL ====\n")
vif(new_model)

cat("\n==== BREUSCH-PAGAN AFTER OUTLIER REMOVAL ====\n")
bptest(new_model)

cat("\n==== SHAPIRO-WILK AFTER OUTLIER REMOVAL ====\n")
shapiro.test(residuals(new_model))

par(mfrow=c(2,2))
plot(new_model)