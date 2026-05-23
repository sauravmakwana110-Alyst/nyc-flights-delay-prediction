library(tidyverse)
library(ISLR2)

l4data <- ISLR2::Auto
#step1
l4data$origin <- factor(l4data$origin, labels = c("American", "European", "Japanese"))
Model <- lm(mpg ~ horsepower * origin, data = l4data)
summary(Model)
coefficients(Model)

ggplot(l4data, aes(x = horsepower, y = mpg)) +
  geom_point() +
  geom_smooth(method = "lm") 

#step2
Cars <- data.frame(
  horsepower = c(100, 100, 170, 170),
  origin = c("American", "Japanese", "American", "Japanese"))

predict(Model, Cars)

#step3
#Both American and Japanese cars experience a decline in fuel efficiency as horsepower increases; Japanese autos continuously get higher mpg than American cars.

#step4
ggplot(l4data, aes(x = horsepower, y = mpg)) +
  geom_point()
#step5
#It is not linear and shows a negative Relation.

#step6
Model2 <- lm(mpg ~ I(horsepower^2), data = l4data)

summary(Model2)

coefficients(Model2)

#step7
Cars2 <- data.frame(horsepower = c(80, 100, 120))

Cars2$sq_horsepower <- Cars2$horsepower^2

Predicted_mpg <- predict(Model2,Cars2)

Predicted_mpg

#step8
#A nonlinear relationship with diminishing differences in mpg as horsepower increases is reflected in the anticipated mpg, which typically drops as horsepower increases.

