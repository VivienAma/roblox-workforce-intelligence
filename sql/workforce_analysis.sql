-- ============================================================
-- PROJECT: Roblox Africa Workforce Intelligence
-- COMPANY: Roblox Africa Operations (Ghana Hub)
-- PROGRAMME: Generation Ghana Data Analytics
-- TEAM: Group 9
-- DATABASE: Google BigQuery
-- PERIOD: 2021–2025
-- ============================================================

-- Note:
-- Each employee has five performance records.
-- COUNT(DISTINCT employee_id) prevents double counting
-- when joining employee and performance datasets.
-- Compensation is basic salary plus allowances in USD.


-- ============================================================
-- QUESTION 1: Are we hiring and placing the right talent
-- in the right departments?
-- ============================================================

-- Q1a. Staff count and average performance by department

SELECT
    d.department_name,
    COUNT(DISTINCT e.employee_id) AS staff,
    ROUND(AVG(p.performance_score), 3) AS avg_performance
FROM roblox_workforce_analytics.employee_dataset AS e
JOIN roblox_workforce_analytics.department AS d
    ON e.department_code = d.department_code
JOIN roblox_workforce_analytics.employee_performance AS p
    ON e.employee_id = p.employee_id
GROUP BY d.department_name
ORDER BY avg_performance DESC;


-- Q1b. Percentage distribution of fields of study by department

SELECT
    d.department_name,
    COUNT(*) AS staff,
    ROUND(COUNTIF(ed.field_of_study = 'Engineering')
        / COUNT(*) * 100, 1) AS pct_engineering,
    ROUND(COUNTIF(ed.field_of_study = 'Data Analytics')
        / COUNT(*) * 100, 1) AS pct_data_analytics,
    ROUND(COUNTIF(ed.field_of_study = 'Computer Science')
        / COUNT(*) * 100, 1) AS pct_computer_science,
    ROUND(COUNTIF(ed.field_of_study = 'Information Technology')
        / COUNT(*) * 100, 1) AS pct_it,
    ROUND(COUNTIF(ed.field_of_study = 'Economics')
        / COUNT(*) * 100, 1) AS pct_economics,
    ROUND(COUNTIF(ed.field_of_study = 'Business Administration')
        / COUNT(*) * 100, 1) AS pct_business
FROM roblox_workforce_analytics.employee_dataset AS e
JOIN roblox_workforce_analytics.department AS d
    ON e.department_code = d.department_code
JOIN roblox_workforce_analytics.education AS ed
    ON e.employee_id = ed.employee_id
GROUP BY d.department_name
ORDER BY d.department_name;


-- ============================================================
-- QUESTION 2: How does educational background influence
-- performance and compensation?
-- ============================================================

-- Q2a. Average compensation by education level

SELECT
    ed.education_level,
    COUNT(*) AS staff,
    ROUND(AVG(f.basic_salary + f.allowances), 0) AS avg_pay_usd
FROM roblox_workforce_analytics.employee_dataset AS e
JOIN roblox_workforce_analytics.education AS ed
    ON e.employee_id = ed.employee_id
JOIN roblox_workforce_analytics.finance_dataset AS f
    ON e.employee_id = f.staff_id
GROUP BY ed.education_level
ORDER BY avg_pay_usd DESC;


-- Q2b. Average performance by education level

SELECT
    ed.education_level,
    ROUND(AVG(p.performance_score), 3) AS avg_performance
FROM roblox_workforce_analytics.education AS ed
JOIN roblox_workforce_analytics.employee_performance AS p
    ON ed.employee_id = p.employee_id
GROUP BY ed.education_level
ORDER BY avg_performance DESC;


-- ============================================================
-- QUESTION 3: Are health, education and compensation
-- investments translating into productivity?
-- ============================================================

-- Q3a. Average performance by training hours

SELECT
    CASE
        WHEN p.training_hours < 70 THEN '1. Under 70 hours'
        WHEN p.training_hours < 85 THEN '2. 70 to 84 hours'
        ELSE '3. 85 hours or more'
    END AS training_group,
    COUNT(*) AS employee_years,
    ROUND(AVG(p.performance_score), 3) AS avg_performance
FROM roblox_workforce_analytics.employee_performance AS p
GROUP BY training_group
ORDER BY training_group;


-- Q3b. Performance and attendance by insurance status

SELECT
    h.insurance_status,
    COUNT(DISTINCT h.employee_id) AS staff,
    ROUND(AVG(p.performance_score), 3) AS avg_performance,
    ROUND(AVG(p.attendance_rate_pct), 2) AS avg_attendance_pct
FROM roblox_workforce_analytics.health_dataset AS h
JOIN roblox_workforce_analytics.employee_performance AS p
    ON h.employee_id = p.employee_id
GROUP BY h.insurance_status
ORDER BY h.insurance_status;


-- Q3c. Average performance by compensation group

SELECT
    CASE
        WHEN f.basic_salary + f.allowances < 6000
            THEN '1. Under $6,000'
        WHEN f.basic_salary + f.allowances < 10000
            THEN '2. $6,000 to $9,999'
        WHEN f.basic_salary + f.allowances < 14000
            THEN '3. $10,000 to $13,999'
        ELSE '4. $14,000 or more'
    END AS pay_group,
    COUNT(DISTINCT f.staff_id) AS staff,
    ROUND(AVG(p.performance_score), 3) AS avg_performance
FROM roblox_workforce_analytics.finance_dataset AS f
JOIN roblox_workforce_analytics.employee_performance AS p
    ON f.staff_id = p.employee_id
GROUP BY pay_group
ORDER BY pay_group;


-- ============================================================
-- QUESTION 4: Are there hidden risks in workforce
-- distribution, costs or employee wellbeing?
-- ============================================================

-- Q4a. Workforce availability and insurance status by department

SELECT
    d.department_name,
    COUNT(*) AS staff,
    COUNTIF(e.employee_status = 'Active') AS active_staff,
    COUNTIF(h.insurance_status = 'Active') AS insured_staff,
    COUNTIF(
        e.employee_status = 'Active'
        AND h.insurance_status IN ('Expired', 'Pending')
    ) AS active_staff_without_active_insurance,
    COUNTIF(h.medical_leave_balance = 0) AS no_medical_leave_left
FROM roblox_workforce_analytics.employee_dataset AS e
JOIN roblox_workforce_analytics.department AS d
    ON e.department_code = d.department_code
JOIN roblox_workforce_analytics.health_dataset AS h
    ON e.employee_id = h.employee_id
GROUP BY d.department_name
ORDER BY active_staff_without_active_insurance DESC;


-- Q4b. Revenue, cost and cost efficiency by department and year

SELECT
    d.department_code,
    d.department_name,
    dp.year,
    dp.total_revenue_generated AS revenue_usd,
    dp.total_cost AS cost_usd,
    dp.total_revenue_generated - dp.total_cost AS surplus_usd,
    ROUND(
        SAFE_DIVIDE(dp.total_revenue_generated, dp.total_cost),
        2
    ) AS revenue_per_dollar_spent
FROM roblox_workforce_analytics.department_performance AS dp
JOIN roblox_workforce_analytics.department AS d
    ON dp.department = d.department_name
ORDER BY d.department_name, dp.year;


-- Q4c. Revenue and cost growth from 2021 to 2025

SELECT
    a.department,
    a.total_revenue_generated AS revenue_2021,
    b.total_revenue_generated AS revenue_2025,
    ROUND(
        SAFE_DIVIDE(
            b.total_revenue_generated - a.total_revenue_generated,
            a.total_revenue_generated
        ) * 100, 1
    ) AS revenue_growth_pct,
    a.total_cost AS cost_2021,
    b.total_cost AS cost_2025,
    ROUND(
        SAFE_DIVIDE(
            b.total_cost - a.total_cost,
            a.total_cost
        ) * 100, 1
    ) AS cost_growth_pct
FROM roblox_workforce_analytics.department_performance AS a
JOIN roblox_workforce_analytics.department_performance AS b
    ON a.department = b.department
WHERE a.year = 2021
    AND b.year = 2025
ORDER BY cost_growth_pct DESC;