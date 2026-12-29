# US Labor Market Intelligence

An Excel workbook that shows where US private-sector jobs and wages moved between 2017 and 2024, and scores 48 states as places to hire.

**Tools:** Excel 365, Power Query (M), Power Pivot, DAX, dynamic arrays, LAMBDA, Git

![Dashboard page](docs/images/02-dashboard.png)

## Business problem

Two readers need the same data for different decisions. An employer asks where to hire next. A treasury asks what the recovery since 2020 means for the payroll tax base. Average wages and headcount alone mislead both of them.

## Key findings

| Finding | Evidence | Why it matters |
|---|---|---|
| The payroll base held when jobs did not | In 2020 jobs fell 6.6% but total wages rose 1.3% | A payroll tax forecast based on headcount would point the wrong way |
| The 2020 wage jump was partly an illusion | The average wage rose 8.5%, and 1.6 points of that came from low-paid jobs disappearing | Remove the mix effect before using 2020 averages for salaries or indexation |
| Real pay peaked in 2021 | In 2024 prices, $78,621 in 2021 and $75,730 in 2024 (-3.7%) | Expect pressure for catch-up pay rises |
| Growth moved south for local reasons | Beyond national growth and industry mix, Texas gained 696 thousand jobs and Florida 510 thousand | Industry mix does not explain the shift, so look at local costs, housing and policy |
| Location choice depends on the strategy | For Finance, Texas leads the balanced score, but only Missouri is in the top ten under all three strategies | Shortlist the states that survive a change of weights |

## Workbook pages

| Page | Purpose |
|---|---|
| Summary | Eight findings with live formulas, actions and limits |
| Dashboard | KPIs, map and trends that follow five dropdowns |
| Recovery | Jobs by industry against 2019, and a projection to 2027 with four scenarios |
| Wages | Wage growth split into pay and mix, real wages and cost of living |
| Shift-share | National growth, industry mix and local edge for each state |
| Location | Scorecard for 48 states by industry, strategy and number of hires |
| Explorer | PivotTables, PivotChart and slicers on the data model |
| Checks | 20 data quality and reconciliation controls |

<details>
<summary>More screenshots</summary>

**Summary**
![Summary page](docs/images/01-summary.png)

**Recovery and projection**
![Recovery page](docs/images/03-recovery-and-projection.png)

**Shift-share**
![Shift-share page](docs/images/04-shift-share.png)

**Location scorecard**
![Location page](docs/images/05-location-scorecard.png)

**Explorer**
![Explorer page](docs/images/06-explorer.png)

</details>

## Data model

```mermaid
flowchart LR
    RAW[Data folder<br/>Excel and CSV] --> SRC[src_ queries<br/>extract only]
    SRC --> STG[stg_ queries<br/>type and clean]
    STG --> FACT[FactLabor<br/>FactStateYear]
    SRC --> DIM[DimYear<br/>DimState<br/>DimIndustry]
    DIM --> FACT
    FACT --> DAX[19 DAX measures] --> PAGES[Pages]
    FACT --> CHK[20 checks]
```

One row in `FactLabor` is one year, one state and one industry. The queries are in [src/power-query](src/power-query) and the measures in [src/dax/measures.dax](src/dax/measures.dax), so changes can be read without opening Excel.

Design choices:

- **Weighted averages.** The average wage is total wages divided by total jobs, never an average of state averages.
- **Withheld is not zero.** Cells that BLS keeps confidential show as n/a.
- **Two calculation paths.** Worksheet formulas and DAX have to give the same totals.
- **Methods are tested.** Four projection methods are compared with the published 2025 totals before one is used.

## Data sources

| Source | Used for |
|---|---|
| US Bureau of Labor Statistics, Quarterly Census of Employment and Wages | Jobs, employers and wages |
| US Census Bureau, population estimates | Jobs per 1,000 residents |
| US Bureau of Economic Analysis, regional price parities | Cost of living by state |
| CPI-U and US dollar to Australian dollar rate, through FRED | Real wages and AUD values |

## Open the workbook

1. Download the repository and keep `Data/` next to the workbook.
2. Open `US_Labor_Market_Intelligence.xlsx` in Excel 365 for Windows and select **Enable Content**.
3. Change the yellow cells. Everything else is calculated.

**Refresh All** also needs the course file `US_Labor_Statistics.xlsx` (2017 to 2020), which is not included here. The workbook opens and works without it.

## Limitations

- Private-sector jobs in 48 states. Alaska, Hawaii, Washington DC and government jobs are not included.
- Five Information cells in 2024 are estimates, because BLS withholds them. National totals are not affected.
- The projection method was tested on one year only.
- The location score uses weights that are a judgement. They can be changed in `Settings`.

## About

Portfolio project by [Muhammad Olgiano Paellorisky](https://github.com/molgianop220791). It extends a training lab that covered 2017 to 2020. The workbook was developed with AI assistance, and the headline figures were recalculated from the raw files outside Excel. Course files are not included.
