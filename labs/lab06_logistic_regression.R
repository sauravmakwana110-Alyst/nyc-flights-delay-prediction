library(caret)
library(tidyverse)
library(rsample)
library(readr)
titanic <- read_csv("C:/Users/saura/Downloads/titanic.csv")
titanic_hidden <- read_csv("C:/Users/saura/Downloads/titanic_hidden.csv")

#step1
titanic <- titanic %>% select(-Name)
titanic_hidden <- titanic_hidden %>% select(-Name)
titanic$Survived <- factor(titanic$Survived, labels = c("Deceased", "Survived"))
titanic_hidden$Survived <- factor(titanic_hidden$Survived, labels = c("Deceased", "Survived"))

#step2
logistic_regression <- glm(Survived ~ ., data = titanic, family = "binomial")
summary(logistic_regression)

#step3
#The coefficient for the Sexmale variable shows that being male lowers the likelihood of survival, as they have much lower odds of survival than females.

#step4
logistic_prediction <- predict(logistic_regression, newdata = titanic_hidden, type = "response")
logistic_prediction_class <- ifelse(logistic_prediction > 0.5, "Survived", "Deceased")
confusionMatrix(factor(logistic_prediction_class), titanic_hidden$Survived)

#step5
train_control <- trainControl(method = "cv", number = 10)
knn_model <- train(
  Survived ~ .,
  data = titanic,
  method = "knn",
  preProcess = c("center", "scale"),
  trControl = train_control
)
knn_model

#step6
#both models are almost same so I will pick Logistics model.