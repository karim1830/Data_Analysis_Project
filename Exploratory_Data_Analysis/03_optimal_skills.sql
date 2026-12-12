/*
Question: What are the most optimal skills for data engineers—balancing both demand and salary?
- Create a ranking column that combines demand count and
 median salary to identify the most valuable skills.
- Focus only on remote Data Engineer positions with specified annual salaries.
- Why?
  - This approach highlights skills that balance market demand 
  and financial reward. It weights core skills appropriately, 
  rather than letting rare, outlier skills distort the results.
*/
SELECT
    s.skills,
    ROUND(MEDIAN(j.salary_year_avg), 0) AS median_salary,
    COUNT(j.*) AS demand_count,
    Round(LN(COUNT(j.*)),1) AS ln_demand_count,
    Round((MEDIAN(j.salary_year_avg) * LN(COUNT(j.*)))/1000000,2) AS optimal_score
FROM job_postings_fact AS j
INNER JOIN skills_job_dim AS sj
    ON j.job_id = sj.job_id
INNER JOIN skills_dim AS s
    ON sj.skill_id = s.skill_id
WHERE
    j.job_title_short = 'Data Engineer'
    AND j.job_work_from_home = TRUE
    AND j.salary_year_avg is NOT NULL
GROUP BY
    s.skills
HAVING
    COUNT(j.*) > 100
ORDER BY
    optimal_score DESC
LIMIT 25;


 /*
=============================================================
Breakdown: Optimal Skills for Data Engineers
=============================================================
 based on the balance between salary and market demand:

 Top Skills by Optimal Score:
 - Terraform leads with a $184K median salary and the highest optimal score (0.97), despite relatively low demand.
 - Python and SQL dominate demand, with over 1,100 postings each, making them essential foundational skills.
 - AWS combines strong demand (783 postings) with a competitive $137K median salary.
 - Airflow ($150K) and Spark ($140K) offer attractive salaries, highlighting the value of orchestration and distributed processing.
 - Kafka ($145K) offers strong earning potential in real-time data processing.
 - Snowflake and Azure highlight the importance of cloud platforms and modern data warehouses.

 Key Insight:
 Python and SQL provide the strongest demand, while Terraform leads in optimal score.
 Combining core skills with cloud and big data technologies can improve career opportunities.

┌────────────┬───────────────┬──────────────┬─────────────────┬───────────────┐
│   skills   │ median_salary │ demand_count │ ln_demand_count │ optimal_score │
│  varchar   │    double     │    int64     │     double      │    double     │
├────────────┼───────────────┼──────────────┼─────────────────┼───────────────┤
│ terraform  │      184000.0 │          193 │             5.3 │          0.97 │
│ python     │      135000.0 │         1133 │             7.0 │          0.95 │
│ sql        │      130000.0 │         1128 │             7.0 │          0.91 │
│ aws        │      137320.0 │          783 │             6.7 │          0.91 │
│ airflow    │      150000.0 │          386 │             6.0 │          0.89 │
│ spark      │      140000.0 │          503 │             6.2 │          0.87 │
│ snowflake  │      135500.0 │          438 │             6.1 │          0.82 │
│ kafka      │      145000.0 │          292 │             5.7 │          0.82 │
│ azure      │      128000.0 │          475 │             6.2 │          0.79 │
│ java       │      135000.0 │          303 │             5.7 │          0.77 │
│ scala      │      137290.0 │          247 │             5.5 │          0.76 │
│ kubernetes │      150500.0 │          147 │             5.0 │          0.75 │
│ git        │      140000.0 │          208 │             5.3 │          0.75 │
│ databricks │      132750.0 │          266 │             5.6 │          0.74 │
│ redshift   │      130000.0 │          274 │             5.6 │          0.73 │
│ gcp        │      136000.0 │          196 │             5.3 │          0.72 │
│ hadoop     │      135000.0 │          198 │             5.3 │          0.71 │
│ nosql      │      134415.0 │          193 │             5.3 │          0.71 │
│ pyspark    │      140000.0 │          152 │             5.0 │           0.7 │
│ mongodb    │      135750.0 │          136 │             4.9 │          0.67 │
│ docker     │      135000.0 │          144 │             5.0 │          0.67 │
│ r          │      134775.0 │          133 │             4.9 │          0.66 │
│ go         │      140000.0 │          113 │             4.7 │          0.66 │
│ bigquery   │      135000.0 │          123 │             4.8 │          0.65 │
│ github     │      135000.0 │          127 │             4.8 │          0.65 │
└────────────┴───────────────┴──────────────┴─────────────────┴───────────────┘
  25 rows                                                           5 columns




=============================================================
*/
