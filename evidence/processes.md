# Planning and reconciliation in three process simulations

These examples use synthetic records to practise business controls from SAP S/4HANA user training. Each example describes a decision and a check a colleague can repeat. The numbers are case inputs and calculated scenarios. No live SAP transaction, ERP implementation or realised saving is claimed.

## Capacity before release · PP and MM

A stock target sets the desired inventory. Production planning must first deduct available stock and confirmed receipts, then check capacity and material availability.

| PACK_A scenario | Available time less required time | Release decision |
| --- | ---: | --- |
| Two hours of overtime included | −625 seconds | Hold for capacity |
| Same overtime, 10% less setup time | +275 seconds | Check materials before release |

The difference is 900 seconds. The scenario therefore assumes 9,000 seconds of baseline setup time. The calculation is `−625 + (9,000 × 0.10) = 275`. The second case is feasible on time alone. Required materials still need confirmation. The [retail stock allocation](https://github.com/dogantunagerguz/promotion-demand-forecast/blob/main/optimization/README.md) is a separate model with its own stock constraint.

## Purchase order, receipt and invoice · MM

Match the order line to its goods receipt and invoice using the order and item together. Compare the invoiced quantity with the accepted quantity. Then compare the billed amount with the amount expected at the agreed unit price, keeping units and currency consistent.

A fictional line, PO3-10, has an absolute price difference of **USD 10**. Flag that line for review before clearing it. The [Austin public-data analysis](https://github.com/dogantunagerguz/austin-procurement-analysis) measures spending and supplier concentration. This price discrepancy belongs only to the training case.

## Payment allocation · SD

A customer account can balance even when individual invoices remain unmatched. Group the allocated payments by invoice before aggregating by order.

| Invoice | Allocated amount less invoiced amount | Follow-up |
| --- | ---: | --- |
| A | −TRY 25 | Investigate short payment |
| B | +TRY 25 | Check allocation of excess payment |
| Order total | TRY 0 | Retain both exceptions |

The signed amounts cancel. The sum of absolute discrepancies is TRY 50, which measures the size of the exceptions, not a financial loss.

## How the checks fit together

At the point of release, confirm capacity and materials. At dispatch, check all units against the deadline. At settlement, reconcile each line or invoice before accepting the total.

[Dispatch case with SQL and process diagrams](dispatch/README.md) · [Portfolio overview](../README.md)
