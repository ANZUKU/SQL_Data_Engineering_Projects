
/* Question: What are the highest-paying skills for data engineers?
- Calculate the median salary for each skill required in data engineer positions
- Focus on remote positions with specified salaries
- Include skill frequency to identify both salary and demand
- Why? Helps identify which skills command the highest compensation while also showing 
    how common those skills are, providing a more complete picture for skill development priorities */



SELECT 
     sd.skills,
     ROUND(MEDIAN(jpf.salary_year_avg),0) AS median_salary,
     COUNT(*) AS demand_Count 
FROM 
    job_postings_fact AS jpf
INNER JOIN skills_job_dim AS sjd
    ON jpf.job_id = sjd.job_id
INNER JOIN skills_dim AS sd
    ON sjd.skill_id = sd.skill_id
WHERE 
    job_title_short = 'Data Engineer'
    AND job_work_from_home = TRUE
GROUP BY 
    sd.skills
HAVING  
    COUNT(*) > 100 
ORDER BY 
    median_salary DESC
LIMIT 20;


/*

Rust commands a clear premium. At $210k it sits $26k above the next tier (Terraform/Golang at $184k), suggesting genuine scarcity rather than just a normal step down the ranking.
High salary doesn't mean high demand. Rust has only 232 postings and Zoom just 127, yet they're among the best-paid skills. 
Compare that to Terraform, which pays nearly as well as Rust ($184k) but appears in 3,248 postings, or Airflow, which doesn't make the top 10 at all despite nearly 10,000 postings. 
The implication is that scarcity, not popularity, is driving the salary premium for skills like Rust and Zoom.
Infrastructure and backend skills dominate. Terraform, Golang, Kubernetes-adjacent tooling, and backend frameworks (Spring, FastAPI, Django) make up most of the list, 
pointing to a market that's paying up for people who can build and operate distributed systems rather than front-end work (the lone exception, TypeScript, just misses the top 10 at $151k).
A few outliers stand out. GDPR and Zoom landing in the top 10 is less about the literal skill and more likely a proxy for senior, compliance-heavy, or remote-collaboration-intensive roles, those tend to pay more regardless of the specific tool listed.



┌────────────┬───────────────┬──────────────┐
│   skills   │ median_salary │ demand_Count │
│  varchar   │    double     │    int64     │
├────────────┼───────────────┼──────────────┤
│ rust       │      210000.0 │          232 │
│ terraform  │      184000.0 │         3248 │
│ golang     │      184000.0 │          912 │
│ spring     │      175500.0 │          364 │
│ neo4j      │      170000.0 │          277 │
│ gdpr       │      169616.0 │          582 │
│ zoom       │      168438.0 │          127 │
│ graphql    │      167500.0 │          445 │
│ mongo      │      162250.0 │          265 │
│ fastapi    │      157500.0 │          204 │
│ django     │      155000.0 │          265 │
│ bitbucket  │      155000.0 │          478 │
│ crystal    │      154224.0 │          129 │
│ c          │      151500.0 │          444 │
│ atlassian  │      151500.0 │          249 │
│ typescript │      151000.0 │          388 │
│ kubernetes │      150500.0 │         4202 │
│ node       │      150000.0 │          179 │
│ airflow    │      150000.0 │         9996 │
│ css        │      150000.0 │          262 │
└────────────┴───────────────┴──────────────┘*/