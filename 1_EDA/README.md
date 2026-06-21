# Exploratory Data Analysis With SQL: Job Market Analysis


![alt text](../images\1_1_Project1_EDA.png)

This SQL project analyzes the relationship between technical skills, market demand, and compensation to identify which skills offer the strongest return for engineers and data professionals. Using job posting data on median salary and posting volume, I engineered a composite scoring model to surface where the market rewards scarcity versus where it rewards breadth.

## Executive summary
- ✅ **Project scope** — Built three SQL queries answering core questions about the data engineer job market: which skills pay the most, which are in highest demand, and which deliver the best combined value

- ✅ **Data modeling** — Joined fact and dimension tables to connect job postings with their associated skills, salaries, and demand metrics

- ✅ **Analytics** — Applied aggregation, filtering, and sorting to rank skills by demand, salary, and a custom weighted "optimal score"

- ✅ **Outcomes** — Surfaced clear SQL/Python dominance, rising demand for cloud and data-pipeline tools, and a salary pattern that rewards scarcity (Terraform, Rust) as much as popularity

Review code : [Top Demanded Query](01_top_demanded_skills.sql) - demand analysis with multi-table joins

Review code: [Highly Payed Skill](02.high_payed_skill.sql) - salary analysis with aggregations

Review code: [Optimal Skill](03_most_optimal_skill.sql) - combined demanded/salary optimization query

## Problem & Context
- 🎯 **Most in-demand:** *Which skills are most in-demand for data engineers?*

- 💰 **Highest paid:** *Which skills command the highest salaries?*

- ⚖️ **Best trade-off:** *What is the optimal skill set balancing demand and compensation?*

![Datawarehouse](../images/1_2_Data_Warehouse.png)
- **Fact Table:** `job_postings_fact` - Central table containing job posting details (job titles, locations, salaries, dates, etc.)
- **Dimension Tables:** 
  - `company_dim` - Company information linked to job postings
  - `skills_dim` - Skills catalog with skill names and types
- **Bridge Table:** `skills_job_dim` - Resolves the many-to-many relationship between job postings and skills

By querying across these interconnected tables, I extracted insights about skill demand, salary patterns, and optimal skill combinations for data engineering roles.

## Tech Stack
- 🐤 **Query Engine:** DuckDB for fast OLAP-style analytical queries  
- 🧮 **Language:** SQL (ANSI-style with analytical functions)  
- 📊 **Data Model:** Star schema with fact + dimension + bridge tables  
- 🛠️ **Development:** VS Code for SQL editing + Terminal for DuckDB CLI  
- 📦 **Version Control:** Git/GitHub for versioned SQL scripts  

## Analysis Overview

## Query Structure
1. **[Top Demanded Skills](./01_top_demanded_skills.sql)** – Identifies the 10 most in-demand skills for remote data engineer positions
2. **[Top Paying Skills](./02.high_payed_skill.sql)** – Analyzes the 25 highest-paying skills with salary and demand metrics
3. **[Optimal Skills](./03_most_optimal_skill.sql)** – Calculates an optimal score using natural log of demand combined with median salary to identify the most valuable skills to learn
### Key Insights

- 🧠 Core languages: SQL and Python each appear in ~29,000 job postings, making them the most demanded skills
- ☁️ Cloud platforms: AWS and Azure are critical for modern data engineering roles- 
- 🧱 Infra & tooling: Kubernetes, Docker, and Terraform are associated with premium salaries
- 🔥 Big data tools: Apache Spark shows strong demand with competitive compensation

## SQL Skills Demonstrated
### Query Design & Optimization

- **Complex Joins**: Multi-table `INNER JOIN` operations across `job_postings_fact`, `skills_job_dim`, and `skills_dim`
- **Aggregations**: `COUNT()`, `MEDIAN()`, `ROUND()` for statistical analysis
- **Filtering**: Boolean logic with `WHERE` clauses and multiple conditions (`job_title_short`, `job_work_from_home`, `salary_year_avg IS NOT NULL`)
- **Sorting & Limiting**: `ORDER BY` with `DESC` and `LIMIT` for top-N analysis

### Data Analysis Techniques

- **Grouping**: `GROUP BY` for categorical analysis by skill
- **Mathematical Functions**: `LN()` for natural logarithm transformation to normalize demand metrics
- **Calculated Metrics**: Derived optimal score combining log-transformed demand with median salary
- **HAVING Clause**: Filtering aggregated results (skills with >= 100 postings)
- **NULL Handling**: Proper filtering of incomplete records (`salary_year_avg IS NOT NULL`)