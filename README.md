# 📊 Telecom Customer Churn Analysis

## 📌 Project Overview

This project focuses on analysing customer churn in the telecommunications industry using Python, Statistical Analysis, Data Visualization, and MySQL.

The main objective is to understand customer behaviour, identify patterns associated with customer churn, analyse high-risk customer segments, and generate meaningful business insights that can help improve customer retention.

The project follows a complete data analytics workflow, starting from data understanding and cleaning to exploratory data analysis, statistical analysis, visualization, and SQL-based business analysis.

## 🎯 Project Objectives

- Understand the structure and characteristics of the telecom customer dataset.
- Identify and handle missing values, duplicate records, and data inconsistencies.
- Perform Exploratory Data Analysis (EDA) to discover customer behaviour patterns.
- Analyse customer churn across different demographic and service-related features.
- Apply statistical techniques to identify meaningful relationships.
- Create visualizations to communicate important findings.
- Perform SQL-based analysis using MySQL.
- Identify customer segments associated with higher churn rates.

## 🛠️ Technologies & Tools Used

| Technology       | Purpose                                     |
| ---------------- | ------------------------------------------- |
| Python           | Data analysis and processing                |
| Pandas           | Data manipulation                           |
| NumPy            | Numerical computations                      |
| Matplotlib       | Data visualization                          |
| Seaborn          | Statistical visualization                   |
| SciPy            | Statistical analysis and hypothesis testing |
| MySQL            | Database management and SQL analysis        |
| Jupyter Notebook | Interactive development                     |
| VS Code          | Development environment                     |
| Git & GitHub     | Version control and project hosting         |

## 📂 Project Structure

```text
Telecom-Customer-Churn-Analysis/
│
├── dataset/
│   ├── Telco-Customer-Churn.csv
│   └── Telco-Customer-Churn-Cleaned.csv
│
├── notebooks/
│   ├── 01_data_understanding.ipynb
│   ├── 02_data_cleaning.ipynb
│   ├── 03_eda.ipynb
│   ├── 04_statistical_analysis.ipynb
│   ├── 05_visualization.ipynb
│   └── 06_mysql_integration.ipynb
│
├── sql
|   ├── customer_churn_analysis.sql
│
└── README.md
```

## 📓 Project Workflow

### 1. Data Understanding

**Notebook:** `01_data_understanding.ipynb`

- Load the original telecom customer dataset.
- Examine dataset dimensions and column names.
- Understand numerical and categorical features.
- Identify the target variable.
- Perform initial data quality checks.

### 2. Data Cleaning

**Notebook:** `02_data_cleaning.ipynb`

- Identify missing values.
- Handle missing and inconsistent records.
- Check and handle duplicate records.
- Examine and convert appropriate data types.
- Prepare the final cleaned dataset.
- Export the cleaned dataset for further analysis.

### 3. Exploratory Data Analysis (EDA)

**Notebook:** `03_eda.ipynb`

- Analyse numerical and categorical features.
- Study customer churn distribution.
- Compare churn across contract types.
- Analyse churn based on internet service and payment methods.
- Explore demographic and service-related customer attributes.
- Perform customer segmentation based on tenure and monthly charges.
- Identify patterns associated with customer churn.

### 4. Statistical Analysis

**Notebook:** `04_statistical_analysis.ipynb`

The statistical analysis includes:

- Mean, Median, and Mode.
- Range, Variance, and Standard Deviation.
- Quartiles and Percentiles.
- Interquartile Range (IQR) and Outlier Detection.
- Distribution Analysis and Skewness.
- Probability Analysis.
- Pearson Correlation.
- Hypothesis Testing using Welch's Independent Samples T-Test.
- Cohen's d Effect Size.
- Confidence Interval Analysis.

### 5. Data Visualization

**Notebook:** `05_visualization.ipynb`

- Customer churn distribution charts.
- Numerical feature distribution plots.
- Categorical feature analysis.
- Churn rate comparison charts.
- Customer segmentation visualizations.
- Multivariate analysis.
- Correlation heatmap.
- Customer churn risk heatmap.
- Customer churn business dashboard.

### 6. MySQL Integration

**Notebook:** `06_mysql_integration.ipynb`

**SQL File:** `customer_churn_analysis.sql`

This section integrates Python with MySQL and performs database-based customer churn analysis.

SQL concepts covered:

- SELECT and WHERE
- GROUP BY and ORDER BY
- Aggregate Functions
- CASE WHEN
- Common Table Expressions (CTEs)
- HAVING
- Subqueries
- Window Functions
- RANK()

Business analysis includes customer churn by contract type, payment method, internet service, tenure, monthly charges, and senior citizen status.

## 📈 Key Business Insights

Based on the analysis:

- Month-to-month contract customers demonstrate a higher churn rate compared to customers with longer-term contracts.
- Customers with shorter tenure are more likely to leave the service.
- Fiber optic customers demonstrate comparatively higher churn among internet service categories.
- Payment methods show different customer churn patterns.
- Statistical analysis indicates a difference in average tenure between churned and non-churned customers.
- Customer segmentation helps identify groups that may require additional retention strategies.

**Note:** These findings represent patterns and associations observed in the dataset and do not necessarily establish cause-and-effect relationships.

## 📊 Dataset Information

**Dataset:** IBM Telco Customer Churn Dataset

The dataset contains customer information, including:

- Customer Demographics
- Account Information
- Internet and Phone Services
- Contract Details
- Payment Methods
- Monthly and Total Charges
- Customer Tenure
- Churn Status

**Target Variable:** `Churn`

- `Yes` – Customer discontinued the service.
- `No` – Customer continued using the service.

## ⚙️ Installation & Setup

### 1. Clone the Repository

```bash
git clone <your-github-repository-url>
```

### 2. Navigate to the Project Directory

```bash
cd Telecom-Customer-Churn-Analysis
```

### 3. Install Required Libraries

```bash
pip install pandas numpy matplotlib seaborn scipy jupyter mysql-connector-python
```

### 4. Run Jupyter Notebook

```bash
jupyter notebook
```

You can also open the notebooks directly using VS Code.

### 5. Execute the Notebooks

For the complete workflow, execute the notebooks in the following order:

1. Data Understanding
2. Data Cleaning
3. Exploratory Data Analysis
4. Statistical Analysis
5. Data Visualization
6. MySQL Integration

**Important:** Run the data cleaning notebook before the notebooks that require the cleaned CSV file.

### 6. MySQL Setup

- Install and start MySQL Server.
- Create the database `customer_churn_db`.
- Configure the database connection in the MySQL integration notebook.
- Execute the SQL queries to perform customer churn analysis.

Never upload database passwords or other sensitive credentials to GitHub.

## 💡 Project Learning Outcomes

Through this project, I gained practical experience in:

- End-to-end data analytics workflow.
- Data preprocessing and cleaning.
- Exploratory Data Analysis.
- Statistical concepts and hypothesis testing.
- Data visualization and interpretation.
- Python and MySQL integration.
- Writing advanced SQL queries.
- Extracting meaningful business insights from real-world datasets.

## 👩‍💻 Author

**KRISHTI PODDAR**

B.Tech Student | Computer Science and Cyber Security

Interested in Data Analytics, Programming, and Software Development.

---

⭐ If you find this project useful, feel free to explore the notebooks and SQL analysis!
