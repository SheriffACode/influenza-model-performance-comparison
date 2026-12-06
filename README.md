# Comparing model performance on the 1978 influenza outbreak in an English boarding school

**Which model best describes the number of pupils in bed, and how reliable are its uncertainty intervals?** We compared four models under three error assumptions using 14 days of observations from a school of 763 pupils. The smallest average error and the best interval coverage came from different fits.

**Fall 2024 · Georgia State University**  
Sheriff Akeeb, Fadil-Rahman Ibrahim and Gerardo Chowell

[Read the final report](report/Influenza_Final_Report.pdf) · [Implementation](implementation/) · [Data and provenance](data/) · [Results](results/) · [Seven assignments](course-materials/)

![Mean absolute error and coverage for all twelve fits](results/performance.png)

## What the data show

| Fit | MAE | MSE | 95% interval coverage | Weighted interval score |
| --- | ---: | ---: | ---: | ---: |
| Gompertz with Poisson errors | 24.22 | 862.76 | 42.86% | 17.77 |
| Gompertz with normal errors | 29.65 | 1,278.64 | 100% | 17.86 |
| Gompertz with negative binomial errors | 36.32 | 1,839.32 | 100% | 21.18 |

The Poisson fit missed by about 24 pupils on average. Its nominal 95% interval covered only six of the fourteen observations. With normal errors the average miss rose by about five pupils, while the interval covered all fourteen. The small sample makes each observation worth about seven percentage points of coverage.

[All 12 combinations](results/calibration_ranking.csv) come from the original calibration exports. The orange reference line marks 95% coverage. Lower MAE, MSE and weighted interval score are preferable. Coverage alone can reward overly wide intervals. The weighted interval score also accounts for width. All fourteen observations entered calibration, so these comparisons do not establish performance on future outbreaks.

## How the comparison works

1. Follow the daily number of pupils in bed from January 22 through February 4. The recovery column is a separate daily series.
2. Compare SEIR, a compartment model, with generalized logistic growth (GLM), Richards and Gompertz curves. Repeat under normal, Poisson and negative binomial errors.
3. Examine point errors alongside interval coverage and sharpness. Keep the [original report values](data/report_table_6.csv), [archived estimates](data/calibration_exports.csv) and [independent Python fits](results/new_fits.csv) distinguishable.

## Run it on GitHub

[Open Run project](https://github.com/SheriffACode/influenza-model-performance-comparison/actions/workflows/run-project.yml) and select **Run workflow** on `main`. Open the completed run and download the results under **Artifacts**. The workflow runs the 12 Python fits, the original score comparison and the charts for assignments 3–7. It has read-only access to the repository. If you are visiting the project, fork it and run the workflow from the Actions tab of your fork.

For a local run, use Python 3.11 in a fresh environment at the repository root.

```bash
python -m pip install -r requirements.txt
python run.py
```

[run.py](run.py) writes to `outputs/`. The [saved results](results/) remain available for comparison.

## Reproduce or extend the work

| Task | Entry point |
| --- | --- |
| Review the source tables and regenerate all figures | [Python driver](implementation/summary.py) |
| Study the objectives, parameter bounds and fitted curves | [Python model code](implementation/analysis.py) |
| Revisit the original MATLAB analysis | [MATLAB runner](implementation/matlab/run_comparison.m) and [toolbox documentation](implementation/matlab/QuantDiffForecast/README.md) |
| Recreate workbook and report plots | [Workbook](implementation/matlab/plot_workbook.m) and [Table 1](implementation/matlab/plot_data2.m) |

In MATLAB, start in the repository root. Use `addpath('implementation/matlab')`, then `run_comparison('GOM',1)` for one fit or `run_comparison` for all twelve. The wrapper uses a 14-day window and the original input, writes to the toolbox output directory and restores the working directory. Codes 0, 1 and 3 select normal, Poisson and negative binomial errors. The included MATLAB files are from the course's [QuantDiffForecast distribution](implementation/matlab/QuantDiffForecast/LICENSE) with the original model code and a separate wrapper. The bundled LICENSE says CC0, while the upstream README describes different terms. Both notices are preserved. MATLAB and the toolboxes used by QuantDiffForecast are separate from the Python workflow.

## Reading the two versions of the data

The spreadsheet has 291 pupils in bed on day 6. Table 1 gives 293. The report also prints 45.83 for the Gompertz negative binomial weighted interval score, while the saved output gives 21.18. The [side-by-side comparison](results/source_comparison.csv) preserves both. The new Python fit uses Table 1, compares the infectious compartment and descriptive growth-curve derivatives with the observations, and fixes negative binomial dispersion at 10. Numerical differences from the MATLAB analysis are expected.

## Course background

The [assignment guide](course-materials/) moves from solving compartment models to estimation, forecast evaluation, ensembles and statistical forecasts. Each of the seven folders identifies the input or saved scores and the code that goes with it.

**Source report** · Akeeb, Ibrahim and Chowell. *Comparing the Performance of Different Models for Influenza Outbreak in a Boarding School in England*, Tables 1–6, Fall 2024. The chart above was generated from the accompanying MATLAB exports.
