library(tidyverse)
library(ISLR2)
library(stargazer)
library(caret)
library(leaps)

ISLR2::Boston
set.seed(12)

#step1&2
singlemodel <- train(
  form = medv ~ lstat,
  data = Boston,
  method = "lm",
  trControl = trainControl(method = "cv", number = 10)
)
singlemodel
# RMSE     Rsquared   MAE     
#6.14796  0.5587704  4.516663

#step3&4
allmodel <- train(
  form = medv ~ .,
  data = Boston,
  method = "lm",
  trControl = trainControl(method = "cv", number = 10)
)
allmodel

#RMSE      Rsquared   MAE     
#4.806723  0.7307678  3.433155

#step5
Subsetmodel <- regsubsets(medv ~ ., data = Boston, nvmax = 13)
Subsetmodel_summary <- summary(Subsetmodel)
plot(Subsetmodel, scale = "adjr2")

#step6&7
bestmodel <- train(
  form=medv~lstat + crim +zn +chas +nox +rm +dis +ptratio,
  data=Boston,
  method= "lm",
  trControl =trainControl(method = "cv",number = 10)
)
bestmodel

#RMSE      Rsquared   MAE   
#4.895503  0.7287729  3.4711

#step8
#Second model looks good than the first due to low RSME, 
#therefore it can be said that second model handles error well. On the other hand they also have almost same MAE.

