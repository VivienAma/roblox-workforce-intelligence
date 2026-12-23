# Workforce Intelligence and Organizational Performance Analysis at Roblox Africa Operations

## Project Overview

This project was completed as part of the Generation Ghana Data Analytics Upskilling Programme.

The project focuses on Roblox Africa Operations (Ghana Hub), examining the relationship between employee performance, educational background, compensation, wellbeing and organizational effectiveness.

The analysis integrates seven datasets covering 30,000 employees across eight departments, with 150,000 employee performance records spanning 2021–2025.

## Business Problem

Despite significant investments in talent acquisition, employee development, compensation and health benefits, management lacks a unified view of how workforce-related decisions affect organizational performance.

The fragmentation of workforce data across different systems limits management's ability to assess talent placement, workforce costs, employee wellbeing and operational efficiency.

This project addresses these challenges by integrating workforce data and generating actionable insights to support evidence-based decision-making.

## Business Questions

1. Are we hiring and placing the right talent in the right departments?
2. How does employee educational background influence performance and compensation?
3. Are health, education and compensation investments translating into productivity?
4. Are there hidden risks in workforce distribution, costs or employee wellbeing?

## Project Objectives

- Integrate workforce data from multiple sources into a unified analytical framework.
- Evaluate employee performance and talent distribution across departments.
- Examine the relationship between education, compensation and productivity.
- Identify employee wellbeing risks and departmental cost inefficiencies.
- Develop an interactive dashboard to support management decision-making.
- Provide actionable recommendations for workforce sustainability and organizational efficiency.

## Tools and Technologies

| Tool | Purpose |
|---|---|
| Microsoft Excel | Data cleaning, preparation and validation |
| SQL (Google BigQuery) | Data integration, querying and analysis |
| Python | Cross-validation of analytical results |
| Interactive Dashboard | Data visualization and business insights |
| Microsoft PowerPoint | Executive presentation |

## Datasets

The project utilized seven datasets:

| Dataset | Description |
|---|---|
| Employee | Employee demographics, positions, department allocation and employment status |
| Department | Department names and organizational structure |
| Education | Educational qualifications and fields of study |
| Health | Insurance status, medical leave eligibility and leave balance |
| Finance | Basic salaries and allowances |
| Employee Performance | Performance scores, training hours, attendance and bonuses |
| Department Performance | Departmental revenue, costs and performance metrics |

## Data Cleaning and Analysis

The following steps were undertaken:

1. Reviewed the datasets to identify missing values, inconsistencies and data quality issues.
2. Applied corrections based on client-provided clarifications.
3. Standardized data formats and validated employee and department identifiers.
4. Integrated the seven datasets using SQL joins.
5. Performed exploratory analysis and calculated key workforce and financial metrics.
6. Cross-validated analytical results using Python.
7. Developed an interactive dashboard to communicate findings.
8. Presented business insights and recommendations.

## Key Performance Indicators

| KPI | Value |
|---|---:|
| Total employees | 30,000 |
| Total departments | 8 |
| Employee performance records | 150,000 |
| Active employees | 10,084 |
| Active workforce percentage | 34% |
| Average employee performance | 3.60/5 |
| Average recorded compensation | $10,417 |
| Active employees with pending or expired insurance | 6,700 |
| Employees with zero medical leave balance | 949 |
| Total departmental revenue (2021–2025) | $104.1 million |
| Revenue per dollar spent (2021–2025) | $1.59 |
| Bonus award rate | 50% |

## Key Findings

### 1. Talent Acquisition and Departmental Placement

- Educational backgrounds were distributed similarly across departments.
- Approximately 14% of employees in Engineering studied engineering, compared with 13% in Marketing.
- Departmental average employee performance scores ranged from 3.584 to 3.614.
- Only 34% of employees were classified as active.

These findings highlight the need to assess skills alignment and workforce availability.

### 2. Education, Performance and Compensation

- Average compensation across education levels varied by approximately $51.
- Diploma holders earned an average of $10,450, compared with $10,439 for doctorate holders.
- Average performance scores across educational qualifications differed by approximately 0.03 points.

Educational qualifications alone showed limited ability to explain differences in employee performance and compensation.

### 3. Employee Investments and Productivity

- Employees with more training hours did not consistently achieve higher performance scores.
- Average attendance remained approximately 92.5% across insurance status groups.
- Higher compensation did not consistently correspond to better employee performance.
- Bonus award rates were similar across performance groups.

These findings highlight the importance of evaluating employee investments against measurable outcomes.

### 4. Workforce, Financial and Wellbeing Risks

- Approximately 66% of active employees had pending or expired insurance status.
- 949 employee records showed a medical leave balance of zero.
- Costs increased faster than revenue in four departments: Customer Support, Data and Analytics, Marketing and Product Management.
- Customer Support experienced a decline in revenue per dollar spent from $1.97 in 2021 to $1.38 in 2025.
- Overall departmental revenue increased from $18.3 million in 2021 to $23.3 million in 2025.

Although the organization recorded revenue growth, underlying workforce and cost efficiency risks require management attention.

## Recommendations

| Area | Recommendation |
|---|---|
| Talent Placement | Introduce skills-based recruitment and departmental placement. |
| Compensation | Review pay and bonus structures to reflect job responsibilities, performance and employee contributions. |
| Employee Development | Evaluate training effectiveness by comparing performance before and after training. |
| Employee Wellbeing | Verify and resolve pending or expired insurance records for active employees. |
| Cost Efficiency | Review budgets in departments where costs are growing faster than revenue. |
| Workforce Management | Audit employee status and leave records to improve workforce planning. |

## Interactive Dashboard

The interactive dashboard provides an executive-level overview of workforce composition, employee performance, compensation, wellbeing and departmental financial efficiency.

It enables users to explore findings and identify areas requiring management attention through interactive visualizations and filters.

### Executive Summary Dashboard

![Executive Summary Dashboard](dashboard/executive_summary.jpg)

[View the Live Interactive Dashboard](https://johnjalil.netlify.app/#executive)

## Limitations

- Employee performance scores show minimal variation, averaging approximately 3.60 across most groups, suggesting that the dataset may be synthetic.
- Annual scores in the department performance dataset range from 3.06 to 4.99, differing from the averages calculated using individual employee performance records.
- Active employees classified as uninsured have either pending or expired insurance status, rather than confirmed absence of coverage.
- Some performance charts use adjusted axis scales to highlight small differences, potentially exaggerating their visual impact.
- The analysis identifies associations between variables but does not establish cause-and-effect relationships.

## Conclusion

The analysis demonstrates that although Roblox Africa Operations experienced revenue growth between 2021 and 2025, opportunities remain to improve workforce management, employee wellbeing and departmental cost efficiency.

By strengthening skills-based recruitment, reviewing compensation structures, evaluating employee development programmes and addressing operational risks, management can support a more productive, cost-efficient and sustainable workforce.

This project also provides a foundation for future predictive analytics, including employee attrition forecasting and strategic workforce planning.

## Repository Structure

- `data/` – Shareable analytical datasets
- `sql/` – SQL queries and analysis
- `dashboard/` – Dashboard and visualizations
- `presentation/` – Final executive presentation

## Project Team – Group 9

- Precious Bobie Ansah
- Vivien Amamoo
- Mercy Achieng Oketch
- John Jalil Aidoo

## Acknowledgements

Generation Ghana – Data Analytics Upskilling Programme

**Project completed:** December 2026

**Disclaimer:** This project was conducted for educational purposes as a capstone case study. Its findings should not be interpreted as verified corporate disclosures by Roblox Corporation.