library(caret)
library(tidyverse)
library(rsample)
library(rpart.plot)
library(rpart)
library(readr)
titanic <- read_csv("C:/Users/saura/Downloads/titanic.csv")
titanic_hidden <- read_csv("C:/Users/saura/Downloads/titanic_hidden.csv")
#step1
titanic <- titanic %>% select(-Name)
titanic_hidden <- titanic_hidden %>% select(-Name)
titanic$Survived <- factor(titanic$Survived, labels = c("Deceased", "Survived"))
titanic_hidden$Survived <- factor(titanic_hidden$Survived, labels = c("Deceased", "Survived"))

#step2
tree_model1 <- train(
  Survived ~ .,
  data = titanic,
  method = "rpart"
)
rpart.plot(tree_model1$finalModel)
tree_model1

#step3
TreePrediction <- predict(tree_model1,titanic_hidden)
confusionMatrix(TreePrediction,titanic_hidden$Survived)

#step4
random_model <- train(
  Survived ~ .,
  data = titanic,
  method = "ranger",
  trcontrol = trainControl(method = "cv", number = 5, classProbs = TRUE),
  num.trees = 100,
  importance = "impurity"
)
random_model

varImp(random_model)