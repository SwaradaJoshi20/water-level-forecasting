# Step 1
# Load necessary libraries for data manipulation and visualization
library(dplyr)    # For data wrangling
library(ggplot2)  # For data visualization

# Install and load the readxl package for Excel file reading
library(readxl)  # For reading Excel files

#Step 2
# Load the data from the Excel file
data <- read_excel("C:/Users/ASUS/Downloads/Hallmark.xlsx")

# View the structure of the data
str(data)
# View the first few rows of the data for inspection
View(data)

# Step 3
# Summary statistics for the entire dataset
summary(data)

# Count the frequency of each category in the Severity column
table(data$Severity)

# Summary statistics for Water Level % variable
summary(data$Water_Level)

# Frequency of each Change_Description
table(data$Change_Description)
# Check for missing values
sum(is.na(data$Water_Level))  # Check missing values in Water_Level
sum(is.na(data$Severity))     # Check missing values in Severity
# Impute missing Water_Level with the median

data$Water_Level[is.na(data$Water_Level)] <- median(data$Water_Level, na.rm = TRUE)

# Verify that there are no missing values now
sum(is.na(data$Water_Level))
# Install and load the mice package
#install.packages("mice")
library(mice)

# Perform multiple imputation on missing values
imputed_data <- mice(data, method = 'pmm', m = 5)
completed_data <- complete(imputed_data, 1)  # Choose the first imputed dataset

# Verify the imputation
sum(is.na(completed_data$Water_Level))

#install.packages("lubridate")
library(lubridate)

# Assuming Time is in 'HH:MM:SS' format
data$Time <- hms(data$Time)
# Convert Date to Date type
data$Date <- as.Date(data$Date, format = "%Y-%m-%d")





# Step 4
# Histogram for Water Level %
ggplot(data, aes(x = Water_Level)) +
  geom_histogram(binwidth = 5, fill = "blue", color = "black") +
  theme_minimal() +
  ggtitle("Distribution of Water Level %")

# Boxplot of Water Level % by Severity
ggplot(data, aes(x = Severity, y = Water_Level)) +
  geom_boxplot(fill = "lightblue") +
  theme_minimal() +
  ggtitle("Water Level % by Severity")

# Step 5
# Compute correlation matrix for numeric variables
correlation <- cor(data %>% select_if(is.numeric))

# Print the correlation matrix
print(correlation)

# Visualize the correlation matrix
library(ggcorrplot)
ggcorrplot(correlation, lab = TRUE)

# Step 6
# Assuming there's a 'Date' column in the dataset, convert it to Date format
data$Date <- as.Date(data$Date)

# Time series plot of Water Level % over time
ggplot(data, aes(x = Date, y = Water_Level, color = Severity)) +
  geom_line() +
  theme_minimal() +
  ggtitle("Water Level % Over Time")

# Step 7
# Perform ANOVA to test the effect of Severity on Water Level %
anova_result <- aov(Water_Level ~ Severity, data = data)
summary(anova_result)

# Step 8
# Perform Tukey's HSD post-hoc test to find out which groups differ
tukey_result <- TukeyHSD(anova_result)

# Print Tukey results
print(tukey_result)

# Extract and view the results for severity comparisons
tukey_result$Severity

# Step 9
# Convert Date and Time into a single Datetime column
data$Datetime <- as.POSIXct(paste(data$Date, data$Time))

# Aggregate the data by Date to calculate average Water Level
daily_summary <- data %>%
  group_by(Date) %>%
  summarise(Avg_Water_Level = mean(Water_Level, na.rm = TRUE))

# Plot the time series of average daily water level
ggplot(daily_summary, aes(x = Date, y = Avg_Water_Level)) +
  geom_line(color = "blue") +
  theme_minimal() +
  ggtitle("Average Daily Water Level Over Time") +
  xlab("Date") + ylab("Average Water Level")

# Step 10
# Convert Severity to a binary variable (CRITICAL vs others)
data$Severity_Binary <- ifelse(data$Severity == "CRITICAL", 1, 0)

# Fit a logistic regression model
model <- glm(Severity_Binary ~ Water_Level, data = data, family = binomial)

# Summary of the model
summary(model)

# Step 11
# Prepare data for clustering: calculate average water level by location
library(cluster)
location_summary <- data %>%
  group_by(Name) %>%
  summarise(Avg_Water_Level = mean(Water_Level, na.rm = TRUE))

# Perform K-means clustering
kmeans_result <- kmeans(location_summary$Avg_Water_Level, centers = 3)

# Add the cluster assignment to the dataset
location_summary$Cluster <- as.factor(kmeans_result$cluster)

# Visualize the clusters
ggplot(location_summary, aes(x = Name, y = Avg_Water_Level, color = Cluster)) +
  geom_point() +
  theme(axis.text.x = element_text(angle = 90)) +
  ggtitle("Clusters of Locations Based on Water Levels")
# Check the cluster summary
summary(location_summary)


# Step 12
# Install and load pROC package for ROC curve and AUC calculation
#install.packages("pROC")
library(pROC)

# Get predicted probabilities from the logistic regression model
predicted_probs <- predict(model, type = "response")

# Plot the ROC curve
roc_curve <- roc(data$Severity_Binary, predicted_probs)
plot(roc_curve)


# Calculate the AUC (Area Under the Curve)
auc(roc_curve)

# Further 
chisq_test <- chisq.test(table(data$Severity, data$Change_Description))
print(chisq_test)
# Example using ARIMA for time series forecasting
library(forecast)
ts_data <- ts(data$Water_Level, frequency = 365)  # Assuming daily data
fit <- auto.arima(ts_data)
forecast(fit, h = 30)  # Forecast next 30 days
# Example using cross-validation for logistic regression
#install.packages("caret")
library(caret)
train_control <- trainControl(method = "cv", number = 10)
cv_model <- train(Severity_Binary ~ Water_Level, data = data, method = "glm", family = binomial, trControl = train_control)
print(cv_model)











