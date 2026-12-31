## remove outliers
data.clean <- data[abs(residuals) < 7500]
residuals.clean <- residuals[abs(residuals) < 7500]
