# upGrad Student Performance & Placement Analysis

> *Which learner behaviours lead to a job offer?*

An end-to-end analysis of student performance and placement outcomes using **Excel, MySQL and Power BI**.

## Project Overview

This project analyses 1,000 learners across 5 courses and 4 batches (Jan 2024 to Oct 2024). It links each learner's attendance, practice scores and mock interviews to their placement outcome, and presents the results in an interactive Power BI dashboard.

The dataset is **synthetic**, created for portfolio practice, and no real learner data is used. The dashboard uses an upGrad-style colour theme. This is a case study and is not affiliated with upGrad.

## Business Questions

- What are the overall placement rate and average package?
- Which courses place best?
- Does attendance affect placement?
- Do mock interviews and practice scores matter?
- Is placement improving across batches?
- Which employers hire the most?
- Which learners are at risk of not being placed?

## Tools Used

| Tool | Purpose |
|---|---|
| Excel | Data cleaning (duplicates, mixed formats, missing values) |
| MySQL / SQL | Joining the three tables and answering business questions |
| Power BI | Interactive dashboard with KPI cards, charts and slicers |

## Dataset

Three related tables, linked by `student_id`:

| Table | What it holds | Raw rows | Clean rows |
|---|---|---|---|
| Students | name, city, qualification, course, batch | 1,020 | 1,000 |
| Performance | attendance, practice score, mock interviews, video hours | 1,016 | 1,000 |
| Placements | placement status, company, job role, package | 1,008 | 1,000 |

The raw files are in `00_Dataset/` and the cleaned files are in `01_Excel_Cleaned_Data/`. The datasets were provided with the project guide.

## Project Workflow

1. **Data cleaning (Excel):** the raw data had duplicates, mixed date formats, inconsistent city and course names, and impossible values. It was cleaned in Excel following the steps in the guide, which brings each table to 1,000 learners. Missing values were left blank, not filled in.
2. **SQL (`02_SQL_Queries.sql`):** creates the tables, joins them into one view (one row per learner, with attendance, score and mock-interview groups and an at-risk flag), and answers 8 business questions.
3. **Power BI (`04_Power_BI_Dashboard.pbix`):** a one-page dashboard built from the joined data.

## Key Insights

| Metric | Result |
|---|---|
| Learners | **1,000** |
| Placement rate | **55.9%** (559 placed) |
| Average package | **7.71 LPA** |
| Average attendance | **76.1%** |
| Average practice score | **63.0** |

- **Attendance matters most.** Learners with 90%+ attendance are placed at **94.1%**, against **11.8%** below 60%.
- **Mock interviews make a big difference.** Placement is **11.1%** with no mocks, **43.4%** with 1-2 and **79.3%** with 3-5.
- **Placed learners prepared more.** They average 80.9% attendance and a 68.2 practice score, against 69.9% and 56.3 for those not placed.
- **Cybersecurity places best (60.7%)** and **Digital Marketing places worst (51.8%)** with the lowest average package (5.22 LPA, against 8.60 LPA for Cloud & DevOps).
- **Every batch is below the 65% target.** The Apr-2024 batch is the weakest at 49.6%.
- **Cognizant, Infosys and TCS hire the most** (54, 52 and 46 learners).
- **117 learners are at risk** (low attendance and low scores), and only 20 of them were placed (17.1%).

## Business Recommendations

- **Make mock interviews mandatory**, since 3 or more mocks lift placement to 79.3%.
- **Send an alert when attendance drops below 75%**, because placement falls from 74.7% to 35.4% below that line.
- **Offer extra support after weak practice tests**, as learners scoring under 50 are placed at only 15.3%.
- **Improve placement support for Digital Marketing** and look into why the Apr-2024 batch lags.

## Dashboard Preview

![Student Performance & Placement Dashboard](Dashboard.png)

The dashboard has slicers for course, batch, city and qualification, and shows placement rate by course, attendance, batch and mock interviews, plus top hiring companies.

## Repository Structure

```
├── 00_Dataset/                        raw data (Students, Performance, Placements)
├── 01_Excel_Cleaned_Data/             cleaned data (same three tables)
├── 02_SQL_Queries.sql                 tables, joined view and 8 business questions
├── 03_SQL_Dashboard_Ready_Data.csv    joined data used by the dashboard
├── 04_Power_BI_Dashboard.pbix         interactive dashboard
├── Dashboard.png                      dashboard screenshot
└── README.md
```

## How to Run

1. Open MySQL and run the setup part of `02_SQL_Queries.sql` (database and tables).
2. Import the three files from `01_Excel_Cleaned_Data/` into the tables, in this order: Students, Performance, Placements.
3. Run the rest of the file to create the joined view and the queries.
4. Open `04_Power_BI_Dashboard.pbix` in Power BI Desktop.

## Limitations

- The data is synthetic, and the results show links between behaviour and placement, not causes.

## Learning Reference

Completed as a guided portfolio project. Using the provided project guide and synthetic dataset as learning references, I worked through the workflow from data preparation and cleaning to SQL analysis, and built the Power BI dashboard.
