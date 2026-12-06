# Mathematical modeling in epidemiology

How well do different models describe the same 14 days of a school outbreak? This Fall 2024 MATH 8501 project compares the SEIR, generalized logistic, Richards, and Gompertz models under normal, Poisson, and negative binomial error assumptions.

The case study follows the 1978 influenza outbreak at an English boarding school. The observations are daily counts of pupils in bed. They are prevalence counts, so a student can appear on more than one day.

## Authors and scope

Sheriff Akeeb and Fadil-Rahman Ibrahim worked on this course project at Georgia State University. The final report also lists Gerardo Chowell. This repository separates the original study's reported metrics from new calculations. It omits lecture materials, assignment prompts, and third-party forecasting packages.

## Reproduce the figures

Run `python analysis.py` with NumPy, SciPy and Matplotlib installed, or run `plot_data2` in MATLAB for the observed series. The Python analysis exports the observed counts, the model comparison and fitted curves. The MATLAB plotting code is adapted from the project source. The course exercises are separate from the final analysis.
