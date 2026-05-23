library(caret)
library(mclust)
library(rsample)
library(glmnet)

#step1
logistic_disease_model <- train(
  Diagnosis ~ . -ID,
  data = mclust::wdbc,
  method = "glm",
  family = "binomial",
  trControl = trainControl(method = "cv", number = 10)
)

#step2
accuracy <- logistic_disease_model$results$Accuracy
accuracy
#[1] 0.9455438

#step3
tune_grid = expand.grid(alpha = 1, lambda = seq(0.0001, 1, length = 10))

#step4
lasso_model <- train(
  Diagnosis ~ . - ID,
  data = wdbc,
  method = "glmnet",
  family = "binomial",
  tuneGrid = tune_grid,
  trControl = trainControl(method = "cv", number = 10)
)

#best accuracy
lasso_accuracy <- max(lasso_model$results$Accuracy)
lasso_accuracy
#[1] 0.963092

#step5
ridge = expand.grid(alpha = 0, lambda = seq(0.0001, 1, length = 10))

ridge_Model <- train(
  Diagnosis ~ . - ID,
  data = wdbc,
  method = "glmnet",
  family = "binomial",
  tuneGrid = ridge,
  trControl = trainControl(method = "cv", number = 10)
)

ridge_accuracy <- max(ridge_Model$results$Accuracy)
ridge_accuracy
#[1] 0.9701106

#step6
#accuracies
logistic_accuracy
lasso_accuracy
ridge_accuracy

bestmodel <- ifelse(logistic_accuracy > lasso_accuracy & logistic_accuracy > ridge_accuracy, "Logistic Regression",
                     ifelse(lasso_accuracy > ridge_accuracy, "LASSO Logistic Regression", "Ridge Logistic Regression"))
bestmodel
#I will choose Ridge logistic regression as it has the highest accuracy among others.