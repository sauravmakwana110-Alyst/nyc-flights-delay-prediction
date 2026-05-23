library(tidyverse)
library(ISLR2)
library(factoextra)
library(caret)

banknotes <- mclust::banknote

#step1
banknotes_dt <- banknotes[, -1]

# Performing PCA
pca <- prcomp(banknotes_dt, scale. = TRUE)

#step2
summary(pca)
screeplot(pca, type = "lines", main = "Scree Plot")

#step3
#I would choose to keep PC1, PC2, PC3 as these together are almost 84.88% .

#step4
pca_dt <- data.frame(PC1 = pca$x[,1], PC2 = pca$x[,2], Status = banknotes$Status)

# Scatter plot
library(ggplot2)
ggplot(pca_dt, aes(x = PC1, y = PC2, color = Status)) +
  geom_point() +
  labs(title = "PCA Scatter Plot", x = "Principal Component 1", y = "Principal Component 2")

#step5
#The graph demonstrates the power of PCA in recognizing patterns within the data, effectively differentiating between the two classes.

#step6
cv_mdl1 <- train(
  Status ~ .,
  data = mclust::banknote,
  method = "glm",
  family = "binomial", #binomial
  trControl = trainControl(method = "cv", number = 10) 
)

cv_mdl1

cv_mdl2 <- train(
  Status ~ .,
  data = mclust::banknote,
  method = "glm",
  preProcess = "pca", 
  family = "binomial",
  trControl = trainControl(method = "cv", number = 10)
)

cv_mdl2

#step7
#In PC1, Diagnoal contributed most while in PC 2, Length contributed more.  