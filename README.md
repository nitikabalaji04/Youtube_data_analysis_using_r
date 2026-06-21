# 📊 YouTube Trending Data Analysis & View Prediction using R

A data analytics and machine learning project developed using R Programming to analyze YouTube Trending Video data from India. The system performs data preprocessing, feature engineering, exploratory data analysis (EDA), visualization, and predictive modeling to identify audience engagement patterns and forecast video popularity.

## 🧠 Problem Statement

With millions of videos uploaded daily, understanding the factors that influence video popularity is critical for content creators and marketers.

This project aims to:

* Analyze trending YouTube video data.
* Identify highly preferred content categories.
* Measure audience engagement.
* Determine optimal publishing times.
* Predict video view counts using machine learning techniques.

## 🛠 Technology Stack

| Component         | Purpose                      |
| ----------------  | ---------------------------- |
| 🐍 R Programming  | Core Analysis Environment    |
| 📊 ggplot2        | Data Visualization           |
| 🔄 dplyr          | Data Manipulation            |
| ⏰ lubridate      | Date-Time Processing         |
| 🤖 caret          | Data Partitioning & Modeling |
| 🌿 Git            | Version Control              |
| 🗂 GitHub          | Repository Management        |


## ⚙️ Core Features

✔ Data Cleaning and Preprocessing

✔ Feature Engineering

✔ Engagement Rate Calculation

✔ Content Category Analysis

✔ Likes vs Views Analysis

✔ Comments vs Views Analysis

✔ Publishing Time Analysis

✔ Linear Regression-Based View Prediction

✔ Statistical Model Evaluation


## 📂 Project Workflow

```text
YouTube Dataset
       │
       ▼
Data Cleaning
       │
       ▼
Feature Engineering
       │
       ▼
Engagement Calculation
       │
       ▼
Exploratory Data Analysis
       │
       ▼
Data Visualization
       │
       ▼
Train-Test Split
       │
       ▼
Linear Regression Model
       │
       ▼
Prediction & Evaluation
```


## 🧩 Data Processing Pipeline

### 🔹 Data Cleaning

* Removed records containing zero view counts.
* Handled missing values using NA removal.
* Standardized date-time attributes.

### 🔹 Feature Engineering

Generated:

* Publish Hour
* Engagement Rate

Formula:

```text
Engagement Rate =
(Likes + Comments) / Views
```

### 🔹 Category Mapping

Converted YouTube Category IDs into meaningful content categories such as:

* Music
* Gaming
* Entertainment
* Education
* Sports
* Science & Technology


## 📊 Analysis Performed

### 📈 Most Preferred Content Analysis

Determines categories receiving the highest average view counts.

### 👍 Likes vs Views Analysis

Evaluates the relationship between user appreciation and content reach.

### 💬 Comments vs Views Analysis

Analyzes audience participation and interaction.

### ⏰ Best Time to Publish Videos

Identifies publishing hours associated with higher video performance.


## 🤖 Machine Learning Model

### Algorithm Used

Linear Regression

### Input Features

* Likes
* Comment Count
* Engagement Rate

### Target Variable

* View Count

### Dataset Split

| Dataset      | Percentage |
| ------------ | ---------- |
| Training Set | 80%        |
| Testing Set  | 20%        |



## 📈 Model Evaluation

The model is evaluated using:

* Correlation between Predicted and Actual Views
* Regression Summary Statistics

Performance insights help assess the influence of engagement metrics on video popularity.


## 📁 Repository Structure

```text
YouTube_Data_Analysis_R/

│
├── youtube_trending_analysis.R
├── Project_Report.pdf
├── README.md
│
└── Graphs/
    ├── preferred_content.png
    ├── likes_vs_views.png
    ├── comments_vs_views.png
    └── best_time_to_publish.png
```


## 📷 Visual Outputs

The project generates visualizations for:

* Content Category Popularity
* Likes vs Views Relationship
* Comments vs Views Relationship
* Publishing Time Performance

(Graph screenshots available in the Graphs directory.)


## 🚀 Future Enhancements

* Random Forest Regression
* XGBoost Prediction Models
* Sentiment Analysis on Video Metadata
* Interactive Dashboard using Shiny
* Real-Time YouTube API Integration


## 🧠 Technical Skills Demonstrated

* Data Cleaning & Preprocessing
* Feature Engineering
* Exploratory Data Analysis (EDA)
* Data Visualization
* Statistical Modeling
* Machine Learning Fundamentals
* Repository Management using Git & GitHub


## 👥 Contributors

*## 👥 Contributors

### Nitika R — Data Analytics & Machine Learning Lead

**Responsibilities:**

* Performed data cleaning, preprocessing, and transformation of YouTube trending data.
* Designed and implemented feature engineering techniques, including engagement rate calculation and publication time extraction.
* Conducted Exploratory Data Analysis (EDA) to identify content consumption patterns and audience behavior.
* Developed data visualizations using ggplot2 to uncover insights related to views, likes, comments, and publishing trends.
* Built and evaluated a Linear Regression model for video view prediction.
* Interpreted analytical results and derived actionable insights from the dataset.

### Moulika R — Documentation & Repository Management Lead

**Responsibilities:**

* Assisted in dataset validation, analysis planning, and result verification.
* Prepared project documentation, technical report, and presentation materials.
* Organized project artifacts, visual outputs, and repository structure.
* Managed GitHub collaboration, version control, and project documentation updates.
* Contributed to testing, review, and interpretation of analytical findings.
* Supported project deployment, demonstration, and final project presentation.

## Conclusion

This project showcases the effective use of R Programming for analyzing and predicting YouTube trending video performance. By applying data cleaning, exploratory data analysis, visualization, and machine learning techniques, meaningful insights were derived from large-scale trending video datasets. The project identifies key factors influencing video popularity and demonstrates the potential of predictive analytics in forecasting content performance. Overall, it highlights practical applications of data science and machine learning in understanding digital content trends and supporting data-driven decision-making.
