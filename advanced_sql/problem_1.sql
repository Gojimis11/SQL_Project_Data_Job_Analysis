SELECT
    job_schedule_type,
    AVG(salary_year_avg) AS year_avg_salary,
    AVG(salary_hour_avg) AS hour_avg_salary
FROM
    job_postings_fact
WHERE
    job_posted_date > '2023-06-1'
GROUP BY
    job_schedule_type;

