# Cost variance reconciliation

Use actual minus planned cost, so positive cost variance is unfavorable. The README baseline reconciles as 68,629,054.29 - 65,950,000 = 2,679,054.29 INR. Relative variance is approximately 4.06% of plan. When plan is zero, report the percentage as undefined rather than dividing by zero. Under filters, sum actual and plan first and compute the ratio from those totals; do not average project percentages. This is an expected-value review, not a completed dashboard test.

## Aggregation example

Project A plans 100 and spends 110 (+10%); project B plans 900 and spends 900 (0%). Combined variance is 10 / 1,000 = 1%, not the unweighted mean of 5%. A zero-plan project with actual spending still contributes to the combined absolute variance; only its individual percentage is undefined.

## Rounding check

Calculate variance using unrounded source amounts and round only for presentation. If displayed project values are rounded to whole rupees, their sum may differ from the displayed portfolio total; reconcile against source precision before diagnosing a data error.
