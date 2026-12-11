# Cost variance reconciliation

Use synthetic figures to check aggregation across projects:

| Project | Planned | Actual | Actual minus planned |
| --- | ---: | ---: | ---: |
| A | 100 | 120 | 20 |
| B | 900 | 810 | -90 |
| Total | 1000 | 930 | -70 |

Portfolio variance percentage is -70 / 1000 = -7%, not the arithmetic mean of the two project percentages (+20% and -10%). Positive actual-minus-planned is unfavorable for costs. If planned cost is zero, report the absolute variance and leave percentage undefined. Reconcile using the same period and department filters across SQL, Excel and the dashboard. These are illustrative values, not actual project data.
