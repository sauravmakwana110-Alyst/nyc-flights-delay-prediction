library(openintro)
library(dplyr)
prjdata <- openintro::nycflights
head(prjdata)
# Fit the regression model
rmodel <- lm(arr_delay ~ dep_delay + air_time + distance + month + day + hour + carrier + origin + dest, data = prjdata)

# Summarize the model
summary(rmodel)

# Residuals vs Fitted values plot
plot(rmodel$fitted.values, rmodel$residuals)
abline(h = 0, col = "red")
title(main = "Residuals vs Fitted")

qqnorm(rmodel$residuals)
qqline(rmodel$residuals, col = "red")
title(main = "Normal Q-Q plot")
#The range from the minimum to the maximum is quite wide (199.659 units).

# Stepwise model selection
stepwise_rmodel <- step(rmodel)
summary(stepwise_rmodel)

#Using the final model, we will make predictions. For example,
#we can predict the arrival delay for a 
#flight with a specified departure delay, air time, distance, etc. Here's how to do it in R:
# New data for prediction
predict_data <- data.frame(
  dep_delay = 10,
  air_time = 180,
  distance = 1000,
  month = 6,
  day = 15,
  hour = 10,
  carrier = 'AA',
  origin = 'JFK',
  dest = 'LAX'
)

# Predict the arrival delay
predicted_delay <- predict(stepwise_rmodel, newdata = predict_data)
predicted_delay
