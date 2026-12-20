# Doğan Tuna Gerguz

**BI & Operations Analyst · Industrial Engineer · Berlin, Germany**

I help teams decide which customers to contact, how much stock to allocate and whether a reported KPI reflects what actually happened. I am looking for junior and graduate roles in business intelligence, data analysis and operations analytics across Germany.

**B.Sc. Industrial Engineering · M.A. International Management · Authorised to work in Germany**

## Selected results

| Decision | Evidence | Inspect the work |
| --- | --- | --- |
| Which customers should sales teams follow up with? | Power Query and DAX grouped about 4,500 customer records across two branches into five segments. In a separate SQL demo, all 48 synthetic reservations survived the joins exactly once. | [Sales workflow](https://github.com/dogantunagerguz/travel-agency-customer-segmentation/blob/main/docs/decision-workflow.md) · [SQL checks](https://github.com/dogantunagerguz/travel-agency-customer-segmentation/blob/main/sql/RESULTS.md#pipeline-reconciliation) |
| What can the reporting team reuse each week? | Standardised preparation and Power BI reporting reduced weekly reporting work across three business lines from about seven hours to two, according to my project records. | [Scope and measurement](https://github.com/dogantunagerguz/driving-school-targeting-and-finance/blob/main/docs/story.md#operational-delivery-notes) |
| How should a retailer allocate limited stock? | I tested the forecast on 12 past promotions. The model proposed 27,345 units of starting stock. Under a 90% supply constraint, Gurobi allocated 24,610 units across 621 store–item pairs. | [Forecast](https://github.com/dogantunagerguz/promotion-demand-forecast) · [Allocation](https://github.com/dogantunagerguz/promotion-demand-forecast/blob/main/optimization/README.md) |
| Does the first dispatch hide late orders? | In a synthetic case, checking the full quantity identified 58 additional late orders out of 1,547. The measured late rate rose from 17.32% to 21.07%. | [SQL, process diagrams and p-chart](https://github.com/dogantunagerguz/dogantunagerguz/blob/main/evidence/dispatch/README.md) |

[How I work](https://github.com/dogantunagerguz/dogantunagerguz/blob/main/docs/working-approach.md) · [Technical evidence](#technical-evidence) · [Qualifications](#bi-skills-and-credentials) · [LinkedIn](https://linkedin.com/in/dogantunagerguz)

## Selected projects

| [Renewal outreach](#renewal-outreach) | [Driving-school targeting & finance](#driving-school-targeting--finance) | [Travel customer analysis](#travel-customer-analysis) |
|:---:|:---:|:---:|
| <a href="https://github.com/dogantunagerguz/psychotechnical-renewal-tracker/blob/main/docs/dashboard.md"><img src="https://raw.githubusercontent.com/dogantunagerguz/psychotechnical-renewal-tracker/main/assets/dashboard.png" width="240" alt="Renewal outreach dashboard preview"></a> | <a href="https://github.com/dogantunagerguz/driving-school-targeting-and-finance/blob/main/docs/dashboard.md"><img src="https://raw.githubusercontent.com/dogantunagerguz/driving-school-targeting-and-finance/main/assets/dashboard.png" width="240" alt="Driving-school targeting dashboard preview"></a> | <a href="https://github.com/dogantunagerguz/travel-agency-customer-segmentation/blob/main/docs/dashboard.md"><img src="https://raw.githubusercontent.com/dogantunagerguz/travel-agency-customer-segmentation/main/assets/dashboard.png" width="240" alt="Travel customer analysis dashboard preview"></a> |
| Who should staff contact next? | Which licence upgrades fit, and what do costs show? | Who returns, and when do they book? |
| [Workflow](https://github.com/dogantunagerguz/psychotechnical-renewal-tracker/blob/main/docs/decision-workflow.md) · [Demo](https://github.com/dogantunagerguz/psychotechnical-renewal-tracker#run-the-public-demo) | [Workflow](https://github.com/dogantunagerguz/driving-school-targeting-and-finance/blob/main/docs/decision-workflow.md) · [Demo](https://github.com/dogantunagerguz/driving-school-targeting-and-finance#run-the-public-demo) | [Workflow](https://github.com/dogantunagerguz/travel-agency-customer-segmentation/blob/main/docs/decision-workflow.md) · [Demo](https://github.com/dogantunagerguz/travel-agency-customer-segmentation#run-the-public-demo) |

The operational reports use private company data. Public repositories provide anonymised screenshots, synthetic-data Power BI demos and separate SQL companions.

### Renewal outreach

**Design decisions**  
Turn renewal-date rules into manageable priority groups and combine interested trainees and external contacts in a source-tagged pool.

**Daily use**  
Staff review priorities, record call outcomes and arrange follow-up. The operational model updates on scheduled Power BI Service refresh. Recorded outcomes then change the open list. The public Desktop demo refreshes manually.

[Project and code](https://github.com/dogantunagerguz/psychotechnical-renewal-tracker) · [KPI definitions and proposed next steps](https://github.com/dogantunagerguz/psychotechnical-renewal-tracker/blob/main/docs/decision-workflow.md#metric-interpretation)

<details>
<summary>View the renewal dashboard</summary>

<a href="https://github.com/dogantunagerguz/psychotechnical-renewal-tracker/blob/main/docs/dashboard.md"><img src="https://raw.githubusercontent.com/dogantunagerguz/psychotechnical-renewal-tracker/main/assets/dashboard.png" width="680" alt="Renewal report with urgency groups and a source-tagged contact pool"></a>

Original report preview with anonymised contact details. Public-demo totals differ. Expressions of interest do not establish completed renewals.
</details>

### Driving-school targeting & finance

**Design decisions**  
Extend a commercial-licence brief to motorcycle and car segments, connect five source types, and add nine expense categories and nominal cost-per-trainee analysis.

**Daily use**  
Staff choose a segment using available class capacity, drill through to contact details and review financial records. Excel preparation and report refresh remain manual.

[Project and code](https://github.com/dogantunagerguz/driving-school-targeting-and-finance) · [Reported outreach and metric scope](https://github.com/dogantunagerguz/driving-school-targeting-and-finance/blob/main/docs/story.md#numbers)

<details>
<summary>View the targeting and finance dashboard</summary>

<a href="https://github.com/dogantunagerguz/driving-school-targeting-and-finance/blob/main/docs/dashboard.md"><img src="https://raw.githubusercontent.com/dogantunagerguz/driving-school-targeting-and-finance/main/assets/dashboard.png" width="680" alt="Candidate decomposition tree from licence segment to cohort and age band"></a>

Targeting preview. The linked walkthrough also covers finance. Screenshot selections are separate from reported outreach counts.
</details>

### Travel customer analysis

**Design decisions**  
Request monthly exports to recover a booking-month proxy, standardise hotel names and correct table grain before joining sources.

**Daily use**  
Lifecycle, booking timing and hotel-location views support sales conversations across two branches and approximately 4,500 customer records. Reports refresh manually. Customer identity is name-based, lifecycle windows use 2026, and recommendation conversion has not been measured.

[Project and code](https://github.com/dogantunagerguz/travel-agency-customer-segmentation) · [End-to-end BI pipeline](https://github.com/dogantunagerguz/travel-agency-customer-segmentation/blob/main/docs/end-to-end-bi-pipeline.md) · [Data gaps and modelling decisions](https://github.com/dogantunagerguz/travel-agency-customer-segmentation/blob/main/docs/story.md#what-i-built)

<details>
<summary>View the customer analysis dashboard</summary>

<a href="https://github.com/dogantunagerguz/travel-agency-customer-segmentation/blob/main/docs/dashboard.md"><img src="https://raw.githubusercontent.com/dogantunagerguz/travel-agency-customer-segmentation/main/assets/dashboard.png" width="680" alt="Travel report with booking lead time, customer lifecycle filters, seasonal sales and hotel demand"></a>

Earlier Power BI export. The current model uses the shorter Customers KPI caption. Public figures are anonymised or synthetic.
</details>

## Forecasting case study

### Promotion demand forecasting

**Task**  
A retail-analytics take-home case — explain why a retail chain missed its promotion forecast, test four commercial beliefs, forecast demand for the next promotion week with an 80% interval, and set order quantities per store.

**Design decisions**  
Separate sales from demand on days the shelf emptied. Learn the promotion lift per store format and category instead of one number for all. Backtest the method on twelve past promotions and calibrate from the result. Size the order with a newsvendor rule.

**Result**  
The forecast was 19,848 units, with an 80% prediction interval of 18,100–21,900. The suggested stock level also accounts for uncertainty and the costs of shortages and excess stock.

[Project and code](https://github.com/dogantunagerguz/promotion-demand-forecast) · [Junior Gurobi extension](https://github.com/dogantunagerguz/promotion-demand-forecast/tree/main/optimization) · [Method and findings](https://github.com/dogantunagerguz/promotion-demand-forecast#the-method) · [What I'd do differently](https://github.com/dogantunagerguz/promotion-demand-forecast#what-id-do-differently)

## Public-data analysis

### City of Austin procurement (FY2023)

**Question**  
Where does a city's goods spend go? How concentrated are suppliers, when are orders placed, and how much runs through master agreements? 10,699 purchase-order lines worth $326M, analysed in Python with pandas.

**Approach**  
Measure spend by line amount, because zero-quantity lines accounted for 45% of spend. Group suppliers by code, not name. Test the expected year-end spike against order dates. Flag a price comparison the data cannot support.

**Result**  
The top 10 of 916 suppliers take 37.4 % of spend. October was the largest month, with 23% of order value, including annual blanket orders. 93.2 % of spend runs through master agreements.

[Project and code](https://github.com/dogantunagerguz/austin-procurement-analysis) · [Junior DuckDB and REST extension](https://github.com/dogantunagerguz/austin-procurement-analysis/blob/main/docs/junior-data-stack.md) · [Notebook](https://github.com/dogantunagerguz/austin-procurement-analysis/blob/main/austin_procurement_fy2023.ipynb) · [Limitations](https://github.com/dogantunagerguz/austin-procurement-analysis#limitations)

<details>
<summary>View the monthly spend chart</summary>

<a href="https://github.com/dogantunagerguz/austin-procurement-analysis#2-timing"><img src="https://raw.githubusercontent.com/dogantunagerguz/austin-procurement-analysis/main/images/monthly_spend.png" width="680" alt="Monthly purchase order value, with October far above the monthly average and September the lowest month"></a>

The chart uses order dates and covers one fiscal year.
</details>

## Technical evidence

Each SQL companion documents sources, table grain, transformation logic, KPI denominators, quality checks and reproducible results. SQL uses synthetic data and is separate from the operational Power BI workflow.

| Companion | Inspectable work | Code and validation |
|---|---|---|
| **Renewal** | Strict date and identity checks. Missing-result handling. Atomic snapshot replacement with replay and rollback regressions | [SQL](https://github.com/dogantunagerguz/psychotechnical-renewal-tracker/tree/main/sql) · [Results](https://github.com/dogantunagerguz/psychotechnical-renewal-tracker/blob/main/sql/RESULTS.md) · [Test evidence](https://github.com/dogantunagerguz/psychotechnical-renewal-tracker/blob/main/sql/TEST_EVIDENCE.md) |
| **Driving school** | Eligibility rules. Finance pre-aggregation. Ranking and source reconciliation | [SQL](https://github.com/dogantunagerguz/driving-school-targeting-and-finance/tree/main/sql) · [Results](https://github.com/dogantunagerguz/driving-school-targeting-and-finance/blob/main/sql/RESULTS.md) |
| **Travel** | Raw/staging layers. Customer-hotel-date star schema. Reservation-grain checks. Lifecycle, LAG and DENSE_RANK | [Pipeline](https://github.com/dogantunagerguz/travel-agency-customer-segmentation/blob/main/docs/end-to-end-bi-pipeline.md) · [SQL](https://github.com/dogantunagerguz/travel-agency-customer-segmentation/tree/main/sql) · [Results](https://github.com/dogantunagerguz/travel-agency-customer-segmentation/blob/main/sql/RESULTS.md) |

**Automated Python/SQL checks**<br>
Renewal [![Renewal tests](https://github.com/dogantunagerguz/psychotechnical-renewal-tracker/actions/workflows/ci.yml/badge.svg?branch=main)](https://github.com/dogantunagerguz/psychotechnical-renewal-tracker/actions/workflows/ci.yml) ·
Driving school [![Driving-school tests](https://github.com/dogantunagerguz/driving-school-targeting-and-finance/actions/workflows/ci.yml/badge.svg?branch=main)](https://github.com/dogantunagerguz/driving-school-targeting-and-finance/actions/workflows/ci.yml) ·
Travel [![Travel tests](https://github.com/dogantunagerguz/travel-agency-customer-segmentation/actions/workflows/ci.yml/badge.svg?branch=main)](https://github.com/dogantunagerguz/travel-agency-customer-segmentation/actions/workflows/ci.yml)

These checks validate the public companions and demo sources. They do not run Power BI Desktop or independently verify reported business outcomes.

## Excel and Python

I split a combined class label into group, year and month fields in Excel so that staff could compare cohorts over time. In a separate travel project, I used Python and openpyxl to consolidate monthly workbooks. The filenames supplied a month-level estimate of the booking date.

[Excel preparation](https://github.com/dogantunagerguz/driving-school-targeting-and-finance/blob/main/docs/story.md#preparing-the-data) · [Workbook processing](https://github.com/dogantunagerguz/travel-agency-customer-segmentation/blob/main/src/merger.py)

## Operations and process analysis

- **Dispatch performance.** The [synthetic order case](https://github.com/dogantunagerguz/dogantunagerguz/blob/main/evidence/dispatch/README.md) uses SQL, BPMN 2.0 and a weekly p-chart to compare two definitions of on-time dispatch. It illustrates the measurement and analysis steps of DMAIC.
- **SAP S/4HANA user training.** The [PP, MM and SD simulations](https://github.com/dogantunagerguz/dogantunagerguz/blob/main/evidence/processes.md) cover production capacity, three-way matching and payment allocation. All examples use fictional records.
- **Research.** My [master’s thesis](https://github.com/dogantunagerguz/dogantunagerguz/blob/main/evidence/research.md) compared two language models on procurement risk detection, using Python and BERTScore to assess semantic similarity.

## Tools and credentials

**Business intelligence** · Power BI Desktop and Service, Power Query, DAX, KPI design, star schemas, Excel  
**Data and automation** · SQL, SQLite, DuckDB, Python, pandas, openpyxl, REST APIs, Git and GitHub Actions  
**Operations** · Demand forecasting, backtesting, stock allocation, Gurobi and process mapping

### BI skills and credentials

| Certification | Project evidence |
|---|---|
| [Microsoft Certified: Power BI Data Analyst Associate (PL-300)](https://learn.microsoft.com/en-us/users/doantunagerguz-9677/credentials/ff0228d54751d69f) | Power Query hotel-name matching and five DAX customer segments for sales staff. [Segmentation rules](https://github.com/dogantunagerguz/travel-agency-customer-segmentation/blob/main/docs/dashboard.md#how-the-segmentation-is-defined) |
| DataCamp SQL Associate | Customer, hotel and date dimensions joined to a booking fact table and reconciled to source rows. [SQL results](https://github.com/dogantunagerguz/travel-agency-customer-segmentation/blob/main/sql/RESULTS.md#pipeline-reconciliation) |

**Training** · DataCamp, Data Analyst in Python (36 hours, completed December 2026). [Applied Python example](https://github.com/dogantunagerguz/travel-agency-customer-segmentation/blob/main/src/merger.py)

**Languages** · Turkish (native), English (C1), German (B2)
