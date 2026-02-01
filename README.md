# Length of Stay Analysis

Analysis of inpatient length of stay patterns using CDC National Hospital Care Survey data.

## Dashboard

[View on Tableau Public](https://public.tableau.com/app/profile/ryan.brockhoff/viz/LengthofStayAnalysis_17664297082040/LengthofStayAnalysis)

## Business Question

Length of stay affects how many patients a hospital can serve and how much each stay costs. This project explores: **What patterns help explain variation in inpatient length of stay?**

## Key Findings

- **Discharge destination drives LOS** — Patients discharged to ICF stay 2.5x longer than those going home (9.04 vs 3.65 days)
- **Volume matters for capacity** — Home discharges consume 50% of total bed-days despite shortest average LOS
- **Right-skewed distribution** — Most patients leave within a few days, but extended stays pull up the average
- **Pattern holds across age groups** — ICF patients stay longest in every age group, not just elderly

## Data

**Source:** [CDC National Hospital Care Survey (NHCS)](https://www.cdc.gov/nchs/nhcs/index.htm)

- 173,493 inpatient discharge records
- Patient-level data with LOS, diagnosis codes, demographics, discharge disposition

## Tools

- **Python** (pandas) - Data conversion and exploration
- **PostgreSQL** - Analysis queries
- **Tableau** - Dashboard visualization

## Project Structure

- **sql/** - Database setup and analysis queries
- **notebooks/** - Python data exploration
- **dashboards/** - Tableau workbook and screenshots
- **case-study.md** - Full analysis writeup

## Limitations

- Survey data (sample, not census of all U.S. hospitals)
- LOS capped at 15 days in source data
- No cost data or hospital characteristics

See [case-study.md](case-study.md) for full methodology and findings.
