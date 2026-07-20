library(readxl)
data_path <- "D:/University/نرم افزار ریاضی/تمرین/Crabs.xlsx"
crb_data <- read_xlsx(data_path)

crb_data$C <- factor(crb_data$C)
crb_data$S <- factor(crb_data$S)

#  Train/Test
set.seed(53)
n <- nrow(crb_data)
train_idx <- sample(1:n, floor(0.8 * n))
train_data <- crb_data[train_idx, ]
test_data <- crb_data[-train_idx, ]
#  barplot(table(df$Sa))

crb_data$C2 <- ifelse(crb_data$C == 2, 1, 0)
crb_data$C3 <- ifelse(crb_data$C == 3, 1, 0)
crb_data$C4 <- ifelse(crb_data$C == 4, 1, 0)

head(crb_data[, c("C", "C2", "C3", "C4")])