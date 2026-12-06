# Zero-denominator KPI review

When filtering the synthetic MIS to a slice with no planned cost or no available staff hours, percentage variance and utilization respectively are undefined. Do not convert these cases into zero percent: zero would suggest a measured absence of variance or utilization.

For each filtered slice, reconcile numerator and denominator independently against source records. Distinguish missing values from genuine zeros. In Power BI, prefer DIVIDE with its default blank result; in SQL use NULLIF on the denominator. Review the HTML and Excel displays for consistent interpretation.

These are analyst review criteria, not new acceptance-test results.
