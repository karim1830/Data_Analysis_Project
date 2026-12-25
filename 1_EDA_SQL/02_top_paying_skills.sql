/*
Question: What are the highest-paying skills for data engineers?
- Calculate the median salary for each skill required in data engineer positions
- Focus on remote positions with specified salaries
- Include skill frequency to identify both salary and demand
- Why?
  - Helps identify which skills command the highest compensation while also showing how common those skills are, providing a more complete picture for skill development priorities.
  - The median is used instead of the average to reduce the impact of outlier salaries.
*/

SELECT
    s.skills,
    ROUND(MEDIAN(j.salary_year_avg), 0) AS median_salary,
    COUNT(j.*) AS demand_count
FROM job_postings_fact AS j
INNER JOIN skills_job_dim AS sj
    ON j.job_id = sj.job_id
INNER JOIN skills_dim AS s
    ON sj.skill_id = s.skill_id
WHERE
    j.job_title_short = 'Data Engineer'
    AND j.job_work_from_home = True
GROUP BY
    s.skills
HAVING
    COUNT(j.*) > 100
ORDER BY
    median_salary DESC
LIMIT 25;



/*
Key Insights
## **Key Insights – Top 10 Skills by Median Salary**

1\. **Rust has the highest median salary:** 210,000, making it the highest-paying skill in the dataset, despite relatively low demand (232 postings).

2\. **Golang and Terraform are strong alternatives:** Both offer a median salary of 184,000. However, Terraform has significantly higher demand (3,248 vs. 912).

3\. **Terraform has the strongest market demand:** With 3,248 postings, it offers an attractive combination of high salary and job opportunities.

4\. **Specialized technologies command high salaries:** Skills such as Neo4j, GraphQL, and FastAPI demonstrate that specialized technical expertise can be highly valuable.

5\. **High salary doesn't necessarily mean high demand:** Rust ranks first in salary but has relatively few job postings, suggesting a more specialized job market.

6\. **The salary gap is relatively significant:** Rust's median salary (210,000) is approximately 33% higher than FastAPI's (157,500).

### **Overall Conclusion**

**Terraform stands out as a particularly attractive skill**, combining a high median salary with substantial market demand. Rust offers the highest earning potential, while Golang provides a good balance between salary and demand.

**Important:** These are associations, not proof that learning a particular skill directly causes a higher salary. Salaries may also depend on experience, location, seniority, and job role.

┌────────────┬───────────────┬──────────────┐
│   skills   │ median_salary │ demand_count │
│  varchar   │    double     │    int64     │
├────────────┼───────────────┼──────────────┤
│ rust       │      210000.0 │          232 │
│ golang     │      184000.0 │          912 │
│ terraform  │      184000.0 │         3248 │
│ spring     │      175500.0 │          364 │
│ neo4j      │      170000.0 │          277 │
│ gdpr       │      169616.0 │          582 │
│ zoom       │      168438.0 │          127 │
│ graphql    │      167500.0 │          445 │
│ mongo      │      162250.0 │          265 │
│ fastapi    │      157500.0 │          204 │
│ bitbucket  │      155000.0 │          478 │
│ django     │      155000.0 │          265 │
│ crystal    │      154224.0 │          129 │
│ c          │      151500.0 │          444 │
│ atlassian  │      151500.0 │          249 │
│ typescript │      151000.0 │          388 │
│ kubernetes │      150500.0 │         4202 │
│ ruby       │      150000.0 │          736 │
│ css        │      150000.0 │          262 │
│ node       │      150000.0 │          179 │
│ airflow    │      150000.0 │         9996 │
│ redis      │      149000.0 │          605 │
│ vmware     │      148798.0 │          136 │
│ ansible    │      148798.0 │          475 │
│ jupyter    │      147500.0 │          400 │
└────────────┴───────────────┴──────────────┘
  25 rows                         3 columns



*/
