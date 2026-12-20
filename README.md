# Code for: Adaptive Learning with Heterogeneous Expectations in an Estimated Medium-Scale New Keynesian Model

This repository contains the MATLAB code and data for:

> Elias, Christopher J. (2022). "Adaptive Learning with Heterogeneous Expectations in an Estimated Medium-Scale New Keynesian Model." *Journal of Macroeconomics*, 71, 103379. https://doi.org/10.1016/j.jmacro.2021.103379

The paper estimates a medium-scale New Keynesian model with constant gain adaptive learning on U.S. data for 1947Q2–2018Q3. In the heterogeneous expectations model (`ALH`) a proportion of agents uses a correctly specified forecasting model and the rest use a misspecified one. In the homogeneous expectations model (`AL`) all agents use the correctly specified model. The paper compares the two models on in-sample fit, marginal likelihood and out-of-sample forecasts, and reports impulse responses and forecast error variance decompositions.

## Requirements

- MATLAB with the Statistics and Machine Learning Toolbox.
- Dynare, only for `RE/Dynare/msnk.mod`, which is not needed for the results of the paper.

## Contents

| Folder | Content | File prefix |
|---|---|---|
| `AL` | Adaptive learning, homogeneous expectations | `msnk_al` |
| `ALH` | Adaptive learning, heterogeneous expectations | `msnk_alh` |
| `RE` | Rational expectations, with a Dynare file in `RE/Dynare`; not reported in the paper | `msnk_re` |
| `Data` | The data workbook `MSNK Data.xlsx` and the script `msnk_data_stats.m` for the statistics of the data | |
| `Figures` | The scripts and data that draw Figures 2 to 16 | |

Each folder is self-contained, and its scripts are run from inside it. The main files in `AL` and `ALH`, where `<prefix>` is the prefix in the table above:

| File | Purpose |
|---|---|
| `<prefix>_main_estimation.m` | Estimation: Random Walk Metropolis-Hastings draws, posterior means, 90 percent intervals and log marginal likelihood (Tables 3 and 6). |
| `<prefix>_main_simulation.m` | Simulation: means, standard deviations, autocorrelations and cross-correlations of the seven observables (Table 4, Figures 2 to 9). |
| `<prefix>_main_forecast.m` | Out-of-sample forecasts and root mean square errors (Table 7). |
| `<prefix>_main_irf_fevd.m` | Impulse responses and forecast error variance decompositions (Figures 10 to 16, Tables 8 and 9). |
| `<prefix>_load_data_set.m` | Loads the data, starting values, priors and proposal settings for the chosen sample. |
| `msnk_data_*.mat` | Quarterly U.S. data: the full data set (1947Q2–2018Q3) and shorter samples. |
| `<prefix>_parameters_<sample>.csv`, `<prefix>_sigma_hat_<sample>.csv` | Starting values and priors (one row per parameter), and the covariance matrix of the proposal distribution. |
| `<prefix>_parameter_estimates*.csv`, `<prefix>_parameter_draws.csv` | Parameter values read by the simulation, impulse response and forecast scripts; see below. |

The other `.m` files are functions that the main scripts call: the model equations and state-space form, the learning algorithm, the Kalman filter, the prior densities, convergence diagnostics and matrix helpers.

## How to run

**Simulation, forecasts and impulse responses.** Run `<prefix>_main_simulation.m`, `<prefix>_main_forecast.m` or `<prefix>_main_irf_fevd.m` from inside `AL` or `ALH`. They need no estimation: the simulation and impulse response scripts read the parameter values in `<prefix>_parameter_estimates.csv`, and the forecast script reads `<prefix>_parameter_draws.csv`. The results are in the workspace:

- Simulation: `results_<variable>_mean`, `results_<variable>_sd`, `results_rel_<variable>`, `results_<variable>_acf` and `results_ccor_<variable 1>_<variable 2>`, where `<variable>` is `dy`, `dc`, `dinve`, `dw`, `labobs`, `pinfobs` or `robs`.
- Forecasts: the structure `rmse`, with one field per variable.
- Impulse responses: `resp_<shock>_<variable>` for periods 0 to 20. Variance decompositions: `fevd_<variable>` and `fevd_<variable>_prop`.

The stored `<prefix>_parameter_estimates.csv` files hold posterior means for the full data set, and the `<prefix>_parameter_draws.csv` files hold posterior means for the sample that ends in 2007Q4, which the forecasts use. Two results of the paper use other values; copy the named file over the default before running the script:

```matlab
% In ALH, before the simulation script (Table 4, Figures 2 to 9)
copyfile('msnk_alh_parameter_estimates_pre_great_recession.csv','msnk_alh_parameter_estimates.csv');
% In AL, before the impulse response script (Tables 8 and 9, Figures 10 to 16)
copyfile('msnk_al_parameter_estimates_full_data_set_rounded.csv','msnk_al_parameter_estimates.csv');
```

To restore a default, copy `<prefix>_parameter_estimates_full_data_set.csv` over `<prefix>_parameter_estimates.csv`. The files `<prefix>_parameter_estimates_robustness.csv` hold the values for the robustness check in Appendix D.

**Figures 2 to 16.** Run `Figures/ACF/figures_acf.m` (Figure 2), `Figures/Cross Correlations/figures_cross_correlations.m` (Figures 3 to 9) and `Figures/IRF/figures_irf.m` (Figures 10 to 16). Each script loads the `.mat` file next to it, which holds the series for the data and the two models.

**Estimation.** The posterior distribution of each model is a chain of 500,000 draws, built from five runs of 100,000 draws. The estimation script does not save or load draws: run from top to bottom, it makes 100,000 draws and then stops at the line that combines the runs, because it expects the variables `mh_theta_1` to `mh_theta_5` from five saved runs. To build a chain:

1. Before each run, set `data_set_identifier` in the estimation script (4 for the full data set, 3 for the sample that ends in 2007Q4) and a different `seed` for each run. For runs after the first, put the last draw of the previous run in the first column of `<prefix>_parameters_<sample>.csv` as the starting values.
2. Run the script. When it stops, save the workspace, for example `save('msnk_alh_mh_full_data_set_run_1.mat');`.
3. After five runs, combine them and calculate the estimates:

   ```matlab
   mh_theta_all = []; log_prior_all = []; log_likelihood_all = [];
   for k = 1:5
       S = load(sprintf('msnk_alh_mh_full_data_set_run_%d.mat',k));
       mh_theta_all = [mh_theta_all; S.mh_theta];
       log_prior_all = [log_prior_all; S.mh_theta_log_prior];
       log_likelihood_all = [log_likelihood_all; S.mh_theta_log_likelihood];
   end
   [estimates_point,estimates_interval] = bayesian_estimates(mh_theta_all,0.1);
   log_marginal_likelihood = modified_harmonic_mean(mh_theta_all,log_prior_all,log_likelihood_all,0.95);
   ```

   Figure 1 is drawn by `msnk_alh_posterior_distributions_learning(mh_theta_all)` in `ALH`.

**Run time.** One estimation run of 100,000 draws takes roughly 6 hours. A simulation takes about half an hour, a forecast a few minutes and the impulse responses a few seconds.

All main scripts start with `clear`, so copy the values that you need before running the next script.

## Notes

- The author's saved Metropolis-Hastings draws and result workspaces (53 files, about 837 MB) are not in the repository, because of their size. They are available from the author on request.
- The code is stored with the settings of the main text of the paper. The tag `v1.0.0` is the code as it was when the paper was published, which had the settings and parameter values of the robustness check in Appendix D. Since then, those settings were changed to the main-text values, and the `RE`, `Data` and `Figures` folders and the named parameter files were added.
- `nearestSPD.m` (John D'Errico), `apm.m`, `momentg.m` and `chis_prb.m` (James P. LeSage), `acf.m` and `gewconv_diagnostic.m` were written by others.

## Citation and license

If you use this code, please cite the paper above; the details are in `CITATION.cff`. The author's code is released under the MIT License; see `LICENSE`. The license does not cover the files by other authors named above.
