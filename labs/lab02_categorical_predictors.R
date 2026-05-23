library(tidyverse)
library(ISLR2)

autodata <- ISLR2::Auto
head(autodata)

autodata$origin <- factor(autodata$origin, labels = c("American", "Europeans", "Japanese"))
#step1
autodata %>% ggplot(aes(x = as.factor(origin), y = mpg )) +
  geom_boxplot()

#step2
#From the Boxplot, we can say that the Japanese automobiles have more mpg as compared to other two countries.

#step3
autodata %>% ggplot(aes(x = as.factor(origin), y = weight )) +
  geom_boxplot()

#step4
#It can be clearly seen that the American automobiles has more weight, and Europeans and Japanese has almost similar weights.

#step5
Smallmodel <- lm(mpg ~ origin, data = autodata)
coef(Smallmodel)

#step6
Predictiondata <- data.frame(origin = c("Japanese"))
predict(Smallmodel, Predictiondata)

#step7
Mediummodel <- lm(mpg ~ origin + weight, data = autodata)
coef(Mediummodel)

#step8
Predictiondata<- data.frame(weight=c(3000,3000),origin=c("American", "Japanese"))
predict(Mediummodel,Predictiondata)

#step9
#Japanese car is 2.32715 times more fuel efficient than other countries.