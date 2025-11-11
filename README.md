This repository contains the complete assets and analysis for a comprehensive data analysis project titled "Lifestyle, Stress & Wellness Patterns." The project's core mission is to examine the crucial, multivariate relationship between technology usage, lifestyle factors (like physical activity and caffeine intake), and mental health indicators (such as stress, anxiety, and depression scores). It showcases a full-stack data pipeline, starting from database creation to advanced statistical analysis and visualization.

Key Objectives & Data
The analysis is based on the Tech_Use_Stress_Wellness-Pro11.csv dataset, which includes metrics like daily screen time, sleep quality, stress levels, and mindfulness practices. The project was divided into two major phases:

Database Management (SQL) for robust data storage and powerful filtering.

Exploratory Data Analysis (Python/Pandas) for statistical modeling and visualization.

Technical Breakdown
Part A: SQL Data Management 💾
The foundation of the project involved establishing a scalable data infrastructure using SQL Server (scripts in SQLQuery12.sql). Key tasks focused on building the database (TechWellnessDB11) and executing complex, aggregate queries. This included calculating the average physical activity hours grouped by gender and identifying specific age groups where the average stress level exceeded the overall dataset mean. Crucially, SQL queries were used for identifying high-risk users—specifically those with caffeine intake over 250 mg and a weekly anxiety score greater than 20, demonstrating essential data filtering capabilities.

Part B: Python Analysis & Visualization 📊
The second phase, detailed in the Jupyter Notebook (PDF export), leveraged Python and Pandas. The pyodbc library connected directly to the SQL database, loading the data into a DataFrame for Exploratory Data Analysis (EDA). This included calculating the overall mean stress level and identifying the row with the lowest sleep quality. Feature Engineering was performed by creating a new HighCaffeine column. The analysis culminated in data visualization, with plots illustrating the distribution of phone usage and the correlation between daily screen time and stress levels, providing clear visual evidence of the key findings.
