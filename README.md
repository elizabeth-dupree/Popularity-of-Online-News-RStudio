# Popularity-of-Online-News-RStudio
Extended an existing study on Mashable news articles by using multiclass classification (Low, Medium, High) rather than only low and high levels to predict online virality

## Overview:
This project explores the prediction of online news popularity using data preprocessing and machine learning techniques in R.

The original group project explored several additional modeling approaches. This repository focuses specifically on the components I personally worked on. I replicated random forest classification using the original dataset for three classes (Low, Medium, High) instead of two (Low, High). Additionally, I cleaned the dataset and removed irrelevant variables and created a 5000 row random sample for additional modeling.

Two separate analytical workflows are included. The data cleaning and LASSO regression analysis was conducted using a 5,000-row sample of the original dataset, while the Random Forest classification analysis used the full dataset. Separate R scripts are provided for each workflow.

## Methods:
- RStudio
- Data cleaning
- Data sampling
- Lasso regression (glmnet)
- Random forest classification
- Multiclass classification
- Model Evaluation

## 1. Data Cleaning & LASSO Regression: 
- Cleaned and preprocessed the original online news dataset
- Identified and removed redundant and irrelevant variables to reduce dataset complexity and computational demands
- Addressed dataset size and processing limitations that caused R to crash when running advanced modeling techniques
- Created a 5,000-row sample of the original dataset for analysis
- Implemented LASSO regression using the glmnet package for regularization and variable selection
- Interpreted selected variables to identify relevant predictors of online news popularity.

## 2. Three-Class Random Forest Classification
- Used the full dataset rather than the sampled subset
- Developed a three-category classification model (Low, Medium, High popularity)
- Evaluated classification performance
- Compared findings against the original binary classification approach, where appropriate


# Reference List: 
[Fernandes, K., Vinagre, J., & Cortez, P. (2015). Predicting the popularity of online news based on social media metrics. Proceedings of the 17th International Conference on Informational Fusion. IEEE.](https://archive.ics.uci.edu/dataset/332/online+news+popularity)

ChatGPT was used to help debug R code, clean the extensive data set, and clarify interpretations for methods used in class. 
