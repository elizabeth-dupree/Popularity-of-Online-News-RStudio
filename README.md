# Popularity-of-Online-News-RStudio
Extended an existing study on Mashable news articles by using multiclass classification (low, medium, high) rather than only low and high levels to predict online virality

## Overview:
The project contains two separate analytical workflows. The LASSO regression analysis was conducted using a 5000 row sample of the original dataset, while the Random Forest classification analysis used the full dataset. Separate scripts are provided to distinguish these approaches.

## Group Members:
Isa Arend, Tommy Delta, Jasmine Dickerson, Liz Dupree

## Features:
- Cleaning large dataset
- Data sampling
- Lasso regression
- Random forest
- Accuracy and AUC

## 1. Data Cleaning & LASSO Regression: 
- Dataset preprocessing and cleaning
- Removal of irrelevant variables
- Sampling of the dataset for analysis
- LASSO regression using glmnet
- Variable selection and interpretation
  
## 2. Three-Class Random Forest Classification
- Used the full dataset rather than the sampled subset
- Developed a three-category classification model (Low, Medium, High popularity)
- Evaluated classification performance
- Compared findings against the original binary classification approach, where appropriate
