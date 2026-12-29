rm(list=ls())
library(tidyverse)
library(dplyr)
library(leaps)
online <- read_csv("OnlineNewsPopularity.csv")
# dropping features
onlinefeatures <- online %>%
  select(
    -url, -timedelta, -data_channel_is_world, -n_non_stop_words, -n_non_stop_unique_tokens, 
    -weekday_is_monday, -weekday_is_tuesday, -weekday_is_wednesday,
    -weekday_is_thursday, -weekday_is_friday, -weekday_is_saturday, -weekday_is_sunday,
    -kw_min_min, -kw_max_min, -kw_min_max, -kw_max_max, -kw_min_avg, -kw_max_avg,
    -self_reference_min_shares, -self_reference_max_shares,
    -global_rate_positive_words, -global_rate_negative_words,
    -min_positive_polarity, -max_negative_polarity,
    -abs_title_subjectivity, -abs_title_sentiment_polarity
  )

# url/timedelta just metadata/ordering
# is world: removing one category to avoid dummy variable problems
# keeping is_weekend to avoid redundancy
# keyword based features are highly correlated, averages are best summary
# average is enough for self-reference features
# sentiment/polarity: many are derived from same text
# keep one or two of unique tokens/nonstop
colnames(onlinefeatures)

onlinefeatures$share_rank <- cut(
  onlinefeatures$shares,
  breaks = quantile(onlinefeatures$shares, probs = c(0, 1/3, 2/3, 1), na.rm = TRUE),
  labels = c("Low", "Mid", "High"),
  include.lowest = TRUE)
# equal sized groups based on share size
table(onlinefeatures$share_rank)

# sample of 5000 rows
set.seed(1)
onlinesample <- onlinefeatures[sample(1:nrow(onlinefeatures), 5000),]
view(onlinesample)

# Split train/test
set.seed(123)
trainIndex <- sample(1:nrow(onlinesample), 0.8 * nrow(onlinesample))
train <- onlinesample[trainIndex, ]
test <- onlinesample[-trainIndex, ]

# LASSO
x_train <- model.matrix(share_rank ~ ., data = train)[, -1]
y_train <- train$share_rank


library(glmnet)
cv.lasso <- cv.glmnet(x_train, y_train, alpha = 1, family = "multinomial")

cv.lasso$lambda.min
coef(cv.lasso, s = "lambda.min")



# selecting best features from all 3 classes (low middle and high)
lasso_coefs <- coef(cv.lasso, s = "lambda.min")

coef_low  <- as.matrix(lasso_coefs$Low)
coef_mid  <- as.matrix(lasso_coefs$Mid)
coef_high <- as.matrix(lasso_coefs$High)
coef_low
coef_mid
coef_high

# Now extract nonzero feature names for each class
features_low  <- rownames(coef_low)[coef_low  != 0]
features_mid  <- rownames(coef_mid)[coef_mid  != 0]
features_high <- rownames(coef_high)[coef_high != 0]

# Combine all unique features that were nonzero in any class
selected_features <- unique(c(features_low, features_mid, features_high))
selected_features
print(selected_features)

