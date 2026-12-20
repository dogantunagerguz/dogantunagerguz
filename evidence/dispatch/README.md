# How many late orders does the first dispatch miss?

**58 orders** left the warehouse in part by the deadline, with units still outstanding. Across a synthetic 20-week baseline, checking the full quantity raised the measured late rate by **3.75 percentage points**.

| Dispatch rule | Late orders | Late rate |
| --- | ---: | ---: |
| First dispatch missed the deadline or never occurred | 268 | 17.32% |
| Quantity dispatched by the deadline was below the order quantity | 326 | 21.07% |

## What counts as late?

The [SQLite analysis](analysis.sql) uses the BASE cohort for weeks 1–20. As of 28 June 2026 at 23:59 UTC, all 1,600 baseline orders were due. Removing 53 cancellations leaves 1,547 eligible orders. The TEST cohort stays separate.

For each order, sum the units issued from the warehouse **at or before** the promised dispatch time. If that sum falls short of the quantity ordered, count the order once as late. The left join retains overdue orders with no shipment. The metric covers warehouse dispatch only. Customer delivery time is outside the scope of the data.

## Compare the two checks

The [BPMN 2.0 file](dispatch-checks.bpmn) contains two illustrative, non-executable processes for the same synthetic order. Both apply the same eligibility test. Only the dispatch decision changes. In the [diagram](dispatch-checks.svg), follow order B from the fixture below. Four of ten units left before the deadline, so the first check marks it on time and the full-quantity check marks it late.

![First-dispatch and full-quantity checks with separate excluded, on-time and late outcomes.](dispatch-checks.svg)

## Where to investigate

Leipzig's dealer channel accounted for **180 of 326 late orders**. Within that channel, 180 of 256 eligible orders were late (70.31%). I would review this group's split shipments and processing times first. The concentration alone cannot establish a cause.

![Weekly full-quantity late rate. All 20 weeks are within their three-sigma limits.](p-chart.svg)

The [weekly counts](weekly.csv) give a weighted baseline rate of 326 / 1,547. The p-chart uses that rate, p, and each week's eligible count, n, to set limits at p ± 3√(p(1−p)/n). The weekly sample size ranges from 75 to 80. The aggregate chart can hide large differences between channels.

## Applying DMAIC to the case

| Step | Decision |
| --- | --- |
| Define | Measure warehouse dispatch against the promised timestamp for each order. |
| Measure | Compare first issue and full quantity using the same 1,547 orders. |
| Analyse | Identify the 58 missed cases and break down counts by site and channel. |
| Improve | Propose flagging incomplete quantities at the deadline and routing them for review. |
| Control | Monitor weekly rates with sample-size-adjusted limits and review site and channel breakdowns. |

The improvement step is a proposal. No post-change operations were observed.

## Check the rule locally

Run these commands from this directory with the SQLite CLI. The [small fictional fixture](fixture.sql) tests a split order completed exactly on time, a late remainder, a late first dispatch and an overdue order without a dispatch. It also covers cancellation, a future deadline and a TEST order.

```sh
sqlite3 -bail -header -column :memory: ".read fixture.sql" ".read analysis.sql"
```

The fixture should return **4 eligible, 2 late by first dispatch, 3 late by full quantity and 1 missed**. To check the larger baseline, sum the count columns in the weekly file. This example publishes aggregates only. All data are synthetic and no operational improvement is claimed.
