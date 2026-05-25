# Load required libraries
library(tidyverse)
library(corrplot)
library(ggcorrplot)
library(car)
library(leaps)
library(olsrr)

# Step 1: Load the dataset
df <- read.csv("AmesHousing.csv")

# Step 2: Exploratory Data Analysis
summary(df)
str(df)

# Visualize SalePrice
hist(df$SalePrice, main="Histogram of SalePrice", xlab="SalePrice", col="lightblue")
boxplot(df$SalePrice, main="Boxplot of SalePrice")

# Step 3: Handle Missing Values
missing_pct <- colSums(is.na(df)) / nrow(df) * 100
missing_cols <- names(missing_pct[missing_pct > 5])
df[missing_cols] <- lapply(df[missing_cols], function(x) ifelse(is.na(x), median(x, na.rm=TRUE), x))

# Step 4: Correlation Matrix
numeric_vars <- df %>% select(where(is.numeric))
cor_matrix <- cor(numeric_vars, use="complete.obs")
corrplot(cor_matrix, method="color", tl.cex=0.6)

# Step 5: Scatterplots
cor_target <- cor_matrix[,"SalePrice"]
top_corr <- names(sort(abs(cor_target), decreasing=TRUE))[2] # Exclude SalePrice itself
low_corr <- names(sort(abs(cor_target), decreasing=FALSE))[1]
mid_corr <- names(sort(abs(cor_target - 0.5), decreasing=FALSE))[1]

ggplot(df, aes_string(x=top_corr, y="SalePrice")) + geom_point() + ggtitle(paste("Top Correlated:", top_corr))
ggplot(df, aes_string(x=low_corr, y="SalePrice")) + geom_point() + ggtitle(paste("Lowest Correlated:", low_corr))
ggplot(df, aes_string(x=mid_corr, y="SalePrice")) + geom_point() + ggtitle(paste("Correlation ~0.5:", mid_corr))

# Step 6: Fit Regression Model with 4 variables
model <- lm(SalePrice ~ GrLivArea + GarageCars + TotalBsmtSF + OverallQual, data=df)
summary(model)

# Step 7: Regression Equation
cat("SalePrice = ", round(coef(model)[1],2), "+", round(coef(model)[2],2), "* GrLivArea +", round(coef(model)[3],2),
    "* GarageCars +", round(coef(model)[4],2), "* TotalBsmtSF +", round(coef(model)[5],2), "* OverallQual\n")

# Step 8: Plot Regression Diagnostics
par(mfrow=c(2,2))
plot(model)

# Step 9: Check for Multicollinearity
vif(model)

# Step 10: Check for Outliers
outlierTest(model)

# Step 11: Refine Model (if needed)
refined_model <- lm(SalePrice ~ GrLivArea + GarageCars + OverallQual, data=df)
summary(refined_model)

# Step 12: All Subsets Regression
subset_model <- regsubsets(SalePrice ~ GrLivArea + GarageCars + TotalBsmtSF + OverallQual + YearBuilt + Full.Bath + X1st.Flr.SF + BsmtFin.SF.1, data=df)
summary(subset_model)

# Display best subsets
best_model <- ols_step_best_subset(model = lm(SalePrice ~ GrLivArea + GarageCars + TotalBsmtSF + OverallQual + YearBuilt + Full.Bath + X1st.Flr.SF + BsmtFin.SF.1, data = df))
print(best_model)
