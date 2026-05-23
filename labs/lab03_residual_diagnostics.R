library(tidyverse)
library(ISLR2)
#Step1
Autoset <- ISLR2::Auto
linearModel <- lm(mpg ~ horsepower, data = Auto)
Autoset$origin <- factor(Autoset$origin, labels = c("American", "Europeans", "Japanese"))

AutoFitted <- linearModel$fitted.values
AutoResiduals <- linearModel$residuals
summary(linearModel)
AutoFitted
AutoResiduals

#step2
plot(AutoFitted, AutoResiduals)

#step3
#Yes it can be said by looking at the plot that it is violating the linear regression. Because the plot shows that it increases Residuals when the fitted goes high.

#step4
hist(AutoResiduals)
qqplot(AutoFitted, AutoResiduals)

#step5
#Yes I believe that the residuals are almost approximately normally distributed as we can see a line in graph. 

#step6
linearModel2 <- lm(horsepower ~ weight + origin + cylinders + acceleration, data = Auto)
AutoFitted2 <- linearModel2$fitted.values
AutoResiduals2 <- linearModel2$residuals
summary(linearModel2)
AutoFitted2
AutoResiduals2

#step6.2
plot(AutoFitted2, AutoResiduals2)

#step6.3
#No Major evidence of violation as the residuals appear randomly distributed around the other axis.

#step6.4
hist(AutoResiduals2)
qqplot(AutoFitted2, AutoResiduals2)

#step6.5
#The histogram shows that they are not roughly normally distributed.
