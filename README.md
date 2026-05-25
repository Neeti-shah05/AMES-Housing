# AMES-Housing

Multiple linear regression analysis on the Ames Housing dataset to predict residential sale prices in R. Covers the full workflow from EDA through model selection, diagnostics, and refinement.

What it does

Explores the dataset with summary statistics, a correlation heatmap, and scatterplots for high, medium, and low correlated features
Imputes missing values using column medians for columns with more than 5% missing data
Fits a multiple linear regression model with four predictors: GrLivArea, GarageCars, TotalBsmtSF, and OverallQual
Checks regression assumptions through diagnostic plots (residuals, Q-Q, scale-location, leverage)
Tests for multicollinearity using VIF and identifies outliers using a Bonferroni-corrected studentized residual test
Runs all-subsets regression across 8 candidate variables using both regsubsets and ols_step_best_subset, selecting the final model by Adjusted R-squared, AIC, BIC, and Mallows Cp
