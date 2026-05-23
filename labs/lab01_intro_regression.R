Auto
mydata <- Auto  %>% select(mpg, horsepower, weight, acceleration)

summary(mydata)
#step1
cor(mydata$mpg, mydata$horsepower)
cor(mydata$mpg, mydata$weight)
cor(mydata$mpg, mydata$acceleration)
#step2
mydata %>% ggplot(aes(x= horsepower,y= mpg)) +
  geom_point() +
  geom_smooth(method = "lm")

mydata %>% ggplot(aes(x= weight,y= mpg)) +
  geom_point() +
  geom_smooth(method = "lm")

mydata %>% ggplot(aes(x= acceleration,y= mpg)) +
  geom_point() +
  geom_smooth(method = "lm")
#step3
The correlation we can observe is that, that the scatterplot for (mpg, horsepower), (mpg, weight) is almost similar and the scatterplot for  (mpg, acceleration) shows that it both moves up with each other.
#step4,5
horsepower_regression <- lm(mpg ~ horsepower, data = mydata)
coef(horsepower_regression)
#step6
weight_regression <- lm(mpg ~ weight, data = mydata)
coef(weight_regression)
#step7
If we increase the horsepower by 1unit then mpg will decrease by 0.15
#step8
mpg_prediction <- data.frame(horsepower = c(190))
predict(horsepower_regression, mpg_prediction)
#step9
mpg_prediction <- data.frame(weight = c(4000))
predict(weight_regression, mpg_prediction)