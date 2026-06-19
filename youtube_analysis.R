# Load Libraries
library(lubridate)
library(ggplot2)
library(caret)
library(dplyr)

# Load Dataset
data <- read.csv("IN_youtube_trending_data.csv")

# Data Cleaning
data <- data[data$view_count != 0, ]
data <- na.omit(data)

# Feature Engineering
data$publishedAt <- ymd_hms(data$publishedAt)
data$publish_hour <- hour(data$publishedAt)

# Engagement Calculation
data$engagement <- (data$likes + data$comment_count) / data$view_count

# Convert Category IDs to Category Names
data$categoryName <- recode(
  as.character(data$categoryId),
  "1"  = "Film & Animation",
  "2"  = "Autos & Vehicles",
  "10" = "Music",
  "15" = "Pets & Animals",
  "17" = "Sports",
  "19" = "Travel & Events",
  "20" = "Gaming",
  "22" = "People & Blogs",
  "23" = "Comedy",
  "24" = "Entertainment",
  "25" = "News & Politics",
  "26" = "Howto & Style",
  "27" = "Education",
  "28" = "Science & Technology",
  "29" = "Nonprofits & Activism"
)

# Most Preferred Content Analysis
popular_content <- data %>%
  group_by(categoryName) %>%
  summarise(avg_views = mean(view_count)) %>%
  arrange(desc(avg_views))

# Graph 1: Most Preferred Content
ggplot(popular_content,
       aes(x = reorder(categoryName, avg_views),
           y = avg_views)) +
  geom_bar(stat = "identity", fill = "purple") +
  coord_flip() +
  labs(
    title = "Most Preferred Content by Users",
    x = "Category Name",
    y = "Average Views"
  )

# Graph 2: Likes vs Views
ggplot(data,
       aes(x = likes,
           y = view_count)) +
  geom_point(color = "blue", alpha = 0.4) +
  labs(
    title = "Relationship Between Likes and Views",
    x = "Likes",
    y = "Views"
  )

# Graph 3: Comments vs Views
ggplot(data,
       aes(x = comment_count,
           y = view_count)) +
  geom_point(color = "darkgreen", alpha = 0.4) +
  labs(
    title = "Relationship Between Comments and Views",
    x = "Comments",
    y = "Views"
  )

# Graph 4: Best Time to Publish Videos
ggplot(data,
       aes(x = factor(publish_hour),
           y = view_count)) +
  geom_boxplot(fill = "orange") +
  labs(
    title = "Best Time to Publish Videos",
    x = "Publish Hour",
    y = "Views"
  )

# Split Data into Training and Testing Sets
set.seed(123)

trainIndex <- createDataPartition(
  data$view_count,
  p = 0.80,
  list = FALSE
)

train <- data[trainIndex, ]
test <- data[-trainIndex, ]

# Linear Regression Model
model <- lm(
  view_count ~ likes + comment_count + engagement,
  data = train
)

# Predictions
predictions <- predict(model, test)

# Correlation Between Predicted and Actual Values
correlation <- cor(predictions, test$view_count)

cat("Correlation between Predicted and Actual Views:", correlation, "\n")

# Model Summary
summary(model)