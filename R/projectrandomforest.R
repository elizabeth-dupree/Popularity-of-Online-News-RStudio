rm(list=ls())
library(tidyverse)
library(dplyr)
library(leaps)
library(tree)
online <- read_csv("OnlineNewsPopularity.csv")
library(randomForest)
online$share_rank <- cut(
  online$shares,
  breaks = quantile(online$shares, probs = c(0, 1/3, 2/3, 1), na.rm = TRUE),
  labels = c("Low", "Mid", "High"),
  include.lowest = TRUE)
view(online)
set.seed(123)
trainIndex <- sample(1:nrow(online), 0.7 * nrow(online))
train <- online[trainIndex, ]
test <- online[-trainIndex, ]

rf.online=randomForest(share_rank~. -shares,data=online,subset=trainIndex,mtry=6,importance=TRUE)
rf.pred <- predict(rf.online, newdata = test)
accuracy <- mean(rf.pred == test$share_rank)
print(accuracy)

importance(rf.online)
varImpPlot(rf.online)

# AUC
library(pROC)
library(dplyr)
install.packages("plyr")
library(plyr)
rf.prob <- predict(rf.online, newdata = test, type = "prob")

multi_auc <- multiclass.roc(response = test$share_rank, 
                            predictor = rf.prob)
multi_auc$auc


write.csv(rf.prob, "rf_probabilities.csv", row.names = FALSE)
write.csv(test$share_rank, "rf_true_labels.csv", row.names = FALSE)

