# HR Analytics Project – Employee Workforce Analysis

## 1. Project Overview

This project focuses on analysing employee workforce data to identify workforce patterns and generate meaningful business insights.

The analysis explores employee demographics, work locations, hiring trends, departments and geographical distribution to support HR planning and decision-making.

## 2. Project Objectives

- Analyse the overall employee workforce.
- Calculate key performance indicators (KPIs).
- Understand employee hiring trends over the years.
- Analyse gender and race distribution.
- Identify employee distribution across states and departments.
- Generate business insights and recommendations.

## 3. Tools and Technologies Used

| Tool | Purpose |
|---|---|
| MySQL Workbench | Database exploration and SQL queries |
| Python | Data cleaning and exploratory data analysis |
| Pandas | Data manipulation and analysis |
| NumPy | Numerical operations |
| Jupyter Notebook | Python analysis environment |
| Power BI | Interactive dashboard and data visualisation |

## 4. Project Workflow

### Step 1: Data Exploration using SQL
- Connected to the HR database.
- Examined the dataset structure and data types.
- Checked for missing values and duplicate records.
- Investigated inconsistent values and date fields.

### Step 2: Data Cleaning using Python
- Imported the dataset using Pandas.
- Created a separate working copy to preserve the original data.
- Standardised identified job-title spelling inconsistencies.
- Converted date columns into appropriate datetime formats.
- Investigated unusual values and retained values that could not be reliably corrected.

### Step 3: Exploratory Data Analysis (EDA)

Analysed:
- Employee age distribution.
- Gender distribution.
- Race distribution.
- Department-wise employee count.
- State-wise employee count.
- Work-location distribution.
- Hiring and termination trends.

### Step 4: Power BI Dashboard

Created visualisations including:
- Total Employees KPI.
- Work Location KPI (Headquarters and Remote).
- Average Age KPI.
- Hiring Trend by Year (Line Chart).
- Gender Distribution (Donut Chart).
- Employees by State (Bar Chart).
- Employees by Department (Bar Chart).
- Employees by Race (Bar Chart).

## 5. Key Performance Indicators

| KPI | Result |
|---|---:|
| Total Employees | 22,214 |
| Headquarters Employees | 75.25% |
| Remote Employees | 24.75% |
| Average Age | 38.43 years |

## 6. Key Findings

- The dataset contains 22,214 employee records.
- Engineering is the largest department, with 6,686 employees.
- Ohio has the highest employee count, with 18,025 employees.
- Male employees account for 50.81% of the workforce.
- White is the largest recorded race category, accounting for 28.49%.
- Hiring counts were relatively consistent across the available years from 2001 to 2020.
- The highest recorded hiring count was in 2018, with 1,147 employees.

## 7. Business Insights and Recommendations

1. **Geographical workforce concentration:** Review the high concentration of employees in Ohio when planning future workforce expansion.

2. **Departmental workforce planning:** Evaluate staffing requirements and workload in Engineering, the largest department.

3. **Remote workforce evaluation:** Monitor productivity, employee engagement and retention among remote employees.

4. **Workforce diversity analysis:** Conduct further analysis of recruitment, promotion, pay and retention to understand workforce opportunities.

5. **Data quality improvement:** Maintain accurate and updated employee hiring and termination records.

## 8. Data Limitations

- The available hiring dates extend only through 2020.
- There are 1,002 termination dates later than the analysis reference date of 13 December 2026; these were excluded from the historical termination trend.
- The dataset does not contain salary, performance ratings, promotion history or termination reasons.
- Age values were analysed as supplied because the original reference date used to calculate age was not confirmed.

These limitations should be considered before making major HR decisions.

## 9. Project Outcome

This project provided practical experience in SQL querying, Python-based data cleaning, exploratory data analysis and Power BI dashboard development.

It demonstrates how raw HR data can be transformed into meaningful insights to support data-driven business decisions.

---

**Project Category:** Data Analytics  
**Domain:** Human Resources Analytics  
**Tools:** MySQL, Python, Pandas, NumPy, Jupyter Notebook and Power BI