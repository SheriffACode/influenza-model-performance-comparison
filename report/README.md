# Comparing model performance on the 1978 boarding school outbreak

[Read the final report (20 pages)](Influenza_Final_Report.pdf) · [Reproduce the comparison](../README.md#run-it-on-github) · [Browse the seven assignments](../course-materials/)

Sheriff Akeeb, Fadil-Rahman Ibrahim and Gerardo Chowell · Georgia State University · Fall 2024

The report asks how much the choice of model and error distribution changes the fit to the same 14 observations. The PDF is a compressed copy of the submitted report. Its text and tables remain searchable.

| Question | Where to look in the report | Corresponding project file |
| --- | --- | --- |
| What was measured each day? | Pages 2–3, Table 1 and Figure 1 | [Data and sources](../data/) |
| What distinguishes the four models and the three error distributions? | Pages 3–7 | [MATLAB implementation](../implementation/matlab/) |
| Which observations are missed by the uncertainty intervals? | Pages 8–15, fitted curves by model | [New Python fits](../results/new_fits.csv) |
| How do the twelve fits compare? | Pages 16–17, Figures 18–19 and Table 6 | [Printed scores](../data/report_table_6.csv) and [saved MATLAB scores](../results/calibration_ranking.csv) |
| What limits the conclusions? | Page 18, discussion | [Differences between the report and the saved files](../results/source_comparison.csv) |

Start on page 17 for the numerical comparison. Read MAE alongside coverage. The Gompertz fit with Poisson errors has the lowest MAE, but its 95% interval covers only 6 of the 14 observations. The normal-error fit covers all 14 with a larger average error. Both comparisons use the calibration sample.
