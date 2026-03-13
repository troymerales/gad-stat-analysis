#install.packages("psych")
#install.packages("readxl")

library(psych)
library(readxl)

# Import data
data <- read_excel("dataset.xlsx")

# Summary statistics
describe(data[, c("ROE","ROA","SP","ENV","FSIZE","LEV")])[,c("mean","sd","min","max")]
summary(data)


# ==========================================
# HISTOGRAMS
# ==========================================
png("histograms.png", width=800, height=800)

par(mfrow = c(2,2))

hist(data$ROE, main="ROE", xlab="ROE", col="white", border="black")
hist(data$ROA, main="ROA", xlab="ROA", col="white", border="black")
hist(data$SP, main="Share Price", xlab="SP", col="white", border="black")
hist(data$ENV, main="ENV Score", xlab="ENV", col="white", border="black")

par(mfrow=c(1,1))

dev.off()


# ==========================================
# BOXPLOTS
# ==========================================
png("boxplots.png", width=800, height=800)

par(mfrow=c(2,2))

boxplot(data$ROE, main="ROE", ylab="ROE", col="white", border="black")
boxplot(data$ROA, main="ROA", ylab="ROA", col="white", border="black")
boxplot(data$SP, main="Share Price", ylab="SP", col="white", border="black")
boxplot(data$ENV, main="ENV Score", ylab="ENV", col="white", border="black")

par(mfrow=c(1,1))

dev.off()


# ==========================================
# BAR GRAPHS
# ==========================================
png("bargraphs.png", width=800, height=800)

par(mfrow=c(2,2))

barplot(table(data$ENV),
        main="ENV Distribution",
        xlab="ENV Score",
        col="white")

barplot(table(round(data$ROE,1)),
        main="ROE Frequency",
        xlab="ROE",
        col="white")

barplot(table(round(data$ROA,1)),
        main="ROA Frequency",
        xlab="ROA",
        col="white")

barplot(table(round(data$SP)),
        main="Share Price Frequency",
        xlab="SP",
        col="white")

par(mfrow=c(1,1))

dev.off()


# ==========================================
# SCATTER PLOTS
# ==========================================
png("scatterplots.png", width=800, height=800)

par(mfrow=c(2,2))

plot(data$ENV, data$ROE,
     main="ENV vs ROE",
     xlab="ENV",
     ylab="ROE",
     pch=19,
     col="black")

plot(data$ENV, data$ROA,
     main="ENV vs ROA",
     xlab="ENV",
     ylab="ROA",
     pch=19,
     col="black")

plot(data$ENV, data$SP,
     main="ENV vs SP",
     xlab="ENV",
     ylab="SP",
     pch=19,
     col="black")

plot(data$FSIZE, data$ROE,
     main="FSIZE vs ROE",
     xlab="FSIZE",
     ylab="ROE",
     pch=19,
     col="black")

par(mfrow=c(1,1))

dev.off()