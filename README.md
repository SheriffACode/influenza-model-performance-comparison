# Mathematical modeling in epidemiology

How well do different models describe the same 14 days of a school outbreak? This Fall 2024 MATH 8501 project compares the SEIR, generalized logistic, Richards, and Gompertz models under normal, Poisson, and negative binomial error assumptions.

The case study follows the 1978 influenza outbreak at an English boarding school. The observations are daily counts of pupils in bed. They are prevalence counts, so a student can appear on more than one day.

## Authors and scope

Sheriff Akeeb and Fadil-Rahman Ibrahim worked on this course project at Georgia State University. The final report also lists Gerardo Chowell. This repository separates the original study's reported metrics from new calculations. It omits lecture materials, assignment prompts, and third-party forecasting packages.

## Reproduce the figures

Run `python analysis.py` with NumPy, SciPy and Matplotlib installed, or run `plot_data2` in MATLAB for the observed series. The Python analysis exports the observed counts, the model comparison and fitted curves. The MATLAB plotting code is adapted from the project source. The course exercises are separate from the final analysis.

## Assignments 1–7

| Assignments | What to run | What it produces |
| --- | --- | --- |
| 1 and 2 | `run_assignments` in MATLAB | Ten compartment model exercises and sensitivity plots. Pass a number from 1 to 10 to select a case. |
| 3–5 | `python assignment_results.py` | Separate calibration and forecast comparisons for the estimation and growth-model exercises. |
| 6 and 7 | The same Python script | Ranked model and ensemble comparisons, followed by the ARIMA, GAM, GLM and Prophet skill matrices. |

The assignment plotting script needs pandas, NumPy and Matplotlib. It uses values from the submitted tables and the exported skill scores. Blank heatmap entries are self-comparisons or undefined scores. The original coursework used QuantDiffForecast, BayesianFitForecast, the n-sub-epidemic framework and StatModPredict. The MATLAB listings credited to Gerardo Chowell remain with the course tools.

## Interpreting the final project

The reported comparison comes from the original score table. The new Python fit uses all 14 points, compares I(t) and descriptive growth derivatives to the count of pupils in bed, and fixes negative-binomial dispersion at 10. These choices support an independent demonstration. The exported curves are in-sample fits. They do not estimate forecasting accuracy.
