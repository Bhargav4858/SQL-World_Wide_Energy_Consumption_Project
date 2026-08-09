# 🌍 Global Energy & Emissions Analysis using SQL

## 📌 Project Overview

This project focuses on analyzing global energy production, energy consumption, greenhouse gas emissions, GDP, and population using SQL. The primary objective is to answer real-world business questions and uncover meaningful insights related to energy usage, economic growth, and environmental sustainability.

The project demonstrates SQL skills including Data Cleaning, Exploratory Data Analysis (EDA), Joins, Common Table Expressions (CTEs), Window Functions, Aggregate Functions, Subqueries, and Business-Oriented Analysis.

---

# 🎯 Objectives

- Analyze global energy production and consumption trends.
- Compare emissions across countries and energy sources.
- Study the relationship between GDP growth and energy production.
- Identify countries contributing the most to global emissions.
- Perform exploratory data analysis using SQL.
- Generate meaningful business insights from energy and economic datasets.

---

# 🛠️ Tools & Technologies

- Database : MySQL
- Language : SQL
- IDE : MySQL Workbench

---

# 🗂️ Database Information

**Database Name:** ENERGYDB2

## Tables Used

| Table Name | Description |
|------------|-------------|
| country | Country master data |
| consumption | Energy consumption by country and year |
| production | Energy production by country and year |
| emission_3 | Greenhouse gas emissions by country and energy type |
| population | Population statistics |
| gdp_3 | GDP statistics |

---

# 🧹 Data Cleaning

The following preprocessing step was performed to maintain consistency across all tables:

- Renamed the **countries** column to **country** in the Population table to simplify joins and maintain uniform column naming.

```sql
ALTER TABLE population
RENAME COLUMN countries TO country;
```

---

# 📊 Exploratory Data Analysis (EDA)

The project explores multiple aspects of the dataset, including:

- Number of countries available
- Year range covered
- Total global emissions
- Total energy production
- Total energy consumption
- Country-wise GDP
- Population statistics
- Highest emission-producing countries
- Highest energy-producing countries
- Highest energy-consuming countries

---

# 💼 Business Questions Solved

### Population & Emissions Analysis

- What are the top 10 countries by population and how do their emissions compare?

### Environmental Analysis

- Which countries have reduced their per-capita emissions the most over the available years?
- What is the global share (%) of emissions by country?
- Which countries have the highest emissions relative to GDP?

### Energy Analysis

- Which countries produce more energy than they consume?
- Which countries consume the most energy per capita?
- Which countries produce the most energy per capita?

### Economic Analysis

- What is the correlation between GDP growth and energy production growth?
- How does GDP relate to energy production and emissions?

---

# 🧠 SQL Concepts Used

- SELECT
- WHERE
- GROUP BY
- HAVING
- ORDER BY
- LIMIT
- INNER JOIN
- CROSS JOIN
- Aggregate Functions
- Subqueries
- Common Table Expressions (CTEs)
- Window Functions (LAG)
- CASE Statements
- Data Cleaning using ALTER TABLE
- Mathematical Calculations
- Aliasing

---

# 📈 Key Business Insights

- China is the largest contributor to global emissions, followed by the United States and India.
- Global emissions are highly concentrated among a few countries, while most nations contribute less than 2% individually.
- Major economies generally exhibit a positive relationship between GDP growth and energy production growth.
- Resource-rich countries produce significantly more energy per capita than densely populated developing nations.
- China records the largest energy deficit, whereas Russia consistently maintains the highest energy surplus.
- Countries with stronger economies generally consume more energy, though the relationship varies based on industrialization and energy policies.

---

# 📚 Skills Demonstrated

- SQL Query Writing
- Relational Database Management
- Data Cleaning
- Exploratory Data Analysis (EDA)
- Business Problem Solving
- Trend Analysis
- Window Functions
- Common Table Expressions (CTEs)
- Aggregate Analysis
- Business Insight Generation

---

# 📂 Project Structure

```
Global Energy & Emissions Analysis

│
├── Project Overview
├── Database Setup
├── Table Creation
├── Data Cleaning
├── Exploratory Data Analysis
│
├── Population Analysis
├── Emissions Analysis
├── Energy Analysis
├── GDP Analysis
├── Business Questions
│
└── Business Insights
```

---

# 🚀 Learning Outcomes

Through this project, I gained hands-on experience in:

- Writing optimized SQL queries
- Performing end-to-end data analysis using SQL
- Solving business problems through SQL
- Working with multiple related tables
- Using CTEs and Window Functions effectively
- Generating actionable business insights from real-world datasets

---

# 🔮 Future Improvements

- Develop an interactive Power BI Dashboard.
- Build a Streamlit dashboard for data visualization.
- Create SQL Views and Stored Procedures.
- Optimize queries using Indexing.
- Integrate Python for predictive analytics and advanced visualizations.

---

# 📌 Conclusion

This project demonstrates the practical application of SQL for solving real-world business problems using global energy, emissions, GDP, and population data. It showcases data cleaning, exploratory data analysis, advanced SQL querying techniques, and business insight generation. The project highlights strong proficiency in SQL while providing meaningful insights into global energy trends, economic growth, and environmental sustainability.

---

# 👨‍💻 Author

**Vempa Bhargav Naidu**

### Skills

- SQL
- Python
- Pandas
- NumPy
- Power BI
- Streamlit
- Data Analysis

---