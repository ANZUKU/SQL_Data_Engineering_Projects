/*
Question: What are the most optimal skills for data engineers—balancing both demand and salary?
- Create a ranking column that combines demand count and median salary to identify the most valuable skills.
- Focus only on remote Data Engineer positions with specified annual salaries.
- Why?
    - This approach highlights skills that balance market demand and financial reward. It weights core skills appropriately instead of letting rare, outlier skills distort the results.
    - The natural log transformation ensures that both high-salary and widely in-demand skills surface as the most practical and valuable to learn for data engineering careers.
*/


SELECT 
    sd.skills,
    ROUND(MEDIAN(jpf.salary_year_avg), 0) AS median_salary,
    ROUND(LN(COUNT(jpf.*)), 1) AS ln_demand,
    ROUND((MEDIAN(jpf.salary_year_avg) * LN(COUNT(jpf.*))) /1000000, 2) AS  optimal_score
FROM 
    job_postings_fact AS jpf
INNER JOIN skills_job_dim AS sjd
    ON jpf.job_id = sjd.job_id
INNER JOIN skills_dim AS sd
    ON sjd.skill_id = sd.skill_id
WHERE 
    jpf.job_title_short = 'Data Engineer'
    AND jpf.job_work_from_home = TRUE
    AND jpf.salary_year_avg IS NOT NULL
GROUP BY 
    sd.skills
HAVING  
    COUNT(jpf.*) > 100
ORDER BY 
    optimal_score DESC
LIMIT 25;

/*

Looking at this table, the score appears to be a composite of salary and market demand, weighted heavily toward salary, with demand acting more as a tiebreaker than a primary driver. A few clear groupings emerge.
The outlier: Terraform (0.97). It has by far the highest salary in the set ($184k, $34k above the next tier) despite mid-pack demand (ln_demand 5.3, well below Python or SQL's 7.0). It scores highest almost entirely on pay, not popularity — a scarcity premium play.
The "safe bet" cluster: Python (0.95), SQL (0.91), AWS (0.91). These combine the highest demand in the table (ln_demand 6.7–7.0) with solid, if unspectacular, salaries ($130k–$137k). They're not the top earners individually, but the breadth of opportunity keeps their scores high. These are the lowest-risk skills to have.
The data-engineering core: Airflow (0.89), Spark (0.87), Snowflake (0.82), Kafka (0.82). Strong salaries ($135k–$150k) paired with respectable demand. This cluster suggests data pipeline and streaming skills are currently a sweet spot of pay and opportunity together, rather than trading one for the other.
The mid-tier specialists (0.65–0.79): Azure, Java, Scala, Git, Kubernetes, Databricks, Redshift, GCP, Hadoop, NoSQL, PySpark, MongoDB, Docker, R, Go, GitHub, BigQuery. Salaries here are still respectable ($128k–$150k) but demand drops off (ln_demand 4.7–5.6), so scores settle in the middle. Many of these are platform- or vendor-specific tools (Azure, GCP, Databricks, Redshift, BigQuery) — valuable but narrower markets than the generalist skills above.
Take-home: the data suggests two distinct strategies for maximizing score. One is going deep on a scarce, high-pay specialty like Terraform, where fewer postings exist but compensation is disproportionately high. The other is staying broad with foundational skills like Python, SQL, and AWS, where the market is large enough that even moderate pay still nets a high score. The weakest position in this table is the middle: cloud-vendor-specific or niche tools (Azure, GCP, BigQuery, MongoDB, Go) that pay reasonably but don't have the scarcity of Terraform or the ubiquity of Python/SQL — they're solid additions to a skill set but unlikely to be the differentiator on their own.
A scatter plot of salary against deman

┌────────────┬───────────────┬───────────┬───────────────┐
│   skills   │ median_salary │ ln_demand │ optimal_score │
│  varchar   │    double     │  double   │    double     │
├────────────┼───────────────┼───────────┼───────────────┤
│ terraform  │      184000.0 │       5.3 │          0.97 │
│ python     │      135000.0 │       7.0 │          0.95 │
│ sql        │      130000.0 │       7.0 │          0.91 │
│ aws        │      137320.0 │       6.7 │          0.91 │
│ airflow    │      150000.0 │       6.0 │          0.89 │
│ spark      │      140000.0 │       6.2 │          0.87 │
│ snowflake  │      135500.0 │       6.1 │          0.82 │
│ kafka      │      145000.0 │       5.7 │          0.82 │
│ azure      │      128000.0 │       6.2 │          0.79 │
│ java       │      135000.0 │       5.7 │          0.77 │
│ scala      │      137290.0 │       5.5 │          0.76 │
│ git        │      140000.0 │       5.3 │          0.75 │
│ kubernetes │      150500.0 │       5.0 │          0.75 │
│ databricks │      132750.0 │       5.6 │          0.74 │
│ redshift   │      130000.0 │       5.6 │          0.73 │
│ gcp        │      136000.0 │       5.3 │          0.72 │
│ hadoop     │      135000.0 │       5.3 │          0.71 │
│ nosql      │      134415.0 │       5.3 │          0.71 │
│ pyspark    │      140000.0 │       5.0 │           0.7 │
│ mongodb    │      135750.0 │       4.9 │          0.67 │
│ docker     │      135000.0 │       5.0 │          0.67 │
│ r          │      134775.0 │       4.9 │          0.66 │
│ go         │      140000.0 │       4.7 │          0.66 │
│ github     │      135000.0 │       4.8 │          0.65 │
│ bigquery   │      135000.0 │       4.8 │          0.65 │
└────────────┴───────────────┴───────────┴───────────────┘
  25 rows                                      4 columns*/