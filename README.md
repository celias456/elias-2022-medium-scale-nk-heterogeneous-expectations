# Replication package: Adaptive Learning with Heterogeneous Expectations in an Estimated Medium-Scale New Keynesian Model

This repository contains the code and data for:

> Elias, Christopher J. (2022). "Adaptive Learning with Heterogeneous Expectations in an Estimated Medium-Scale New Keynesian Model." *Journal of Macroeconomics*, 71, 103379. https://doi.org/10.1016/j.jmacro.2021.103379

The paper estimates a medium-scale New Keynesian model with constant gain adaptive learning on U.S. data for 1947Q2–2018Q3. In the heterogeneous expectations model (ALH in the paper, `ALH` in the code) a proportion of agents uses a correctly specified forecasting model and the rest use a misspecified one. In the homogeneous expectations model (AL in the paper, `AL` in the code) all agents use the correctly specified model. The paper compares the two models on in-sample fit, marginal likelihood and out-of-sample forecasts, and reports impulse responses and forecast error variance decompositions.

## Requirements

- MATLAB with the Statistics and Machine Learning Toolbox (`mvnrnd`, `normrnd`, `unifrnd`, `prctile`, `chi2inv`).
- The author's saved posterior draws, which are archived on Harvard Dataverse and are not in this repository; see [Archived files](#archived-files). They are needed for Tables 3 and 6 and Figure 1, unless the estimation is run again. Tables 4, 7, 8 and 9 and Figures 2 to 16 can be produced from this repository alone.
- Dynare is needed only for `RE/Dynare/msnk.mod`, which is not part of the replication steps; see [Dynare files](#dynare-files).

The results in the paper were most likely produced with MATLAB R2019b on Windows; the release was not recorded at the time. This package was tested with MATLAB R2025a on Windows 11. See [Verification](#verification) for what was tested.

## Contents

| Folder | Content | File prefix |
|---|---|---|
| `AL` | Adaptive learning, homogeneous expectations | `msnk_al` |
| `ALH` | Adaptive learning, heterogeneous expectations | `msnk_alh` |
| `RE` | Rational expectations; not reported in the paper | `msnk_re` |
| `Data` | The data workbook and the script for the statistics of the data | |
| `Figures` | The scripts and data that draw Figures 2 to 16 | |

Each folder is self-contained, and its scripts are run from inside it.

The files in `AL` and `ALH`, where `<prefix>` is the prefix in the table above:

| File | Purpose |
|---|---|
| `<prefix>_main_estimation.m` | Estimation script. Draws from the posterior distribution with the Random Walk Metropolis-Hastings algorithm, then calculates the posterior means, the 90 percent intervals and the log marginal likelihood (Tables 3 and 6). |
| `<prefix>_main_simulation.m` | Simulation script. Simulates the model and calculates means, standard deviations, autocorrelations and cross-correlations of the seven observables (Table 4, Figures 2 to 9). |
| `<prefix>_main_forecast.m` | Forecast script. Calculates out-of-sample forecasts and root mean square errors (Table 7). |
| `<prefix>_main_irf_fevd.m` | Impulse responses and forecast error variance decompositions (Figures 10 to 16, Tables 8 and 9). |
| `<prefix>_load_data_set.m` | Loads the data, starting values, priors and proposal distribution settings for the chosen sample. |
| `<prefix>_random_walk_metropolis_hastings_algorithm.m`, `<prefix>_log_posterior_calculate.m`, `log_prior_calculate.m`, `log_pdf_*.m` | Metropolis-Hastings algorithm, log posterior kernel and prior densities. |
| `<prefix>_build_state_space_matrices.m`, `msnk_alh_update_state_space_matrices.m` | Model equations, heterogeneous expectations equilibrium (HEE) and state-space form. |
| `<prefix>_update_beliefs.m`, `msnk_alh_initialize_learning.m`, `rls_update_beliefs.m`, `rls_update_moment_matrix.m`, `ridge_correction_mechanism.m` | Constant gain adaptive learning. |
| `kalman_filter.m`, `kalman_filter_initialize.m` | Kalman filter for the likelihood. |
| `bayesian_estimates.m`, `modified_harmonic_mean.m` | Posterior means and intervals; log marginal likelihood by the modified harmonic mean. A comment in the second file says that the code and notation follow Herbst and Schorfheide, *Bayesian Estimation of DSGE Models*. |
| `acf.m`, `cross_correlation.m` | Autocorrelations and cross-correlations, called by the simulation script. |
| `matrix_inverse.m`, `matrix_quadratic_solve.m`, `test_*.m` | Matrix helper functions and checks. |
| `<prefix>_posterior_distributions.m`, `<prefix>_trace_plots.m`, `<prefix>_recursive_mean_plots.m`, `recursive_mean.m`, `gewconv_diagnostic.m`, `apm.m`, `momentg.m`, `chis_prb.m` | Histograms of the draws, trace plots, recursive mean plots and Geweke convergence diagnostics. The calls to these functions in the estimation script are commented out. `ALH` also has `msnk_alh_posterior_distributions_learning.m`, which draws Figure 1. |
| `nearestSPD.m` | Nearest symmetric positive definite matrix. Third-party code; see [Third-party code](#third-party-code). |
| `msnk_data_*.mat` | Data; see [Data](#data). |
| `<prefix>_parameters_<sample>.csv`, `<prefix>_sigma_hat_<sample>.csv` | Starting values, priors and proposal covariance matrices; see [Data](#data). |
| `<prefix>_parameter_estimates*.csv`, `<prefix>_parameter_draws.csv` | Parameter values read by the simulation, impulse response and forecast scripts; see [Parameter values](#parameter-values-for-the-simulation-forecast-and-impulse-response-scripts). |

The simulation, forecast and impulse response scripts in `AL` call the `msnk_alh_*` functions, with the learning gain of type-B agents set to 0 and the proportion of type-A agents set to 1. `AL` has its own copies of these functions. The `AL` estimation script calls the `msnk_al_*` functions, `msnk_alh_initialize_learning.m` and `msnk_alh_update_state_space_matrices.m`.

`RE` holds the rational expectations version of the model: the agents' beliefs are set to the equilibrium values and are not updated. It has an estimation script (`msnk_re_estimation.m`), its own loader, Metropolis-Hastings and posterior functions with the prefix `msnk_re`, and copies of the shared functions. The paper does not report results from it. `RE/Dynare/msnk.mod` is described under [Dynare files](#dynare-files).

`Data` holds `MSNK Data.xlsx`, the script `msnk_data_stats.m` with the two functions that it calls (`acf.m`, `cross_correlation.m`), and `msnk_data.mat`, the data file that the script reads.

`Figures` has the folders `ACF`, `Cross Correlations` and `IRF`. Each holds one script (`figures_acf.m`, `figures_cross_correlations.m`, `figures_irf.m`) and the `.mat` file of the series that the script plots.

No file reads `AL/msnk_data_post_great_recession.mat` or `ALH/msnk_data_post_great_recession.mat` (data for 2008Q1–2018Q3); the forecast scripts take these quarters from the full data set.

## Data

### Observed series

The data are quarterly U.S. series. Appendix B of the paper describes the raw series, which come from FRED (Federal Reserve Bank of St. Louis), and how they are transformed. The `.mat` files hold the transformed series that the models use: `dy` output growth, `dc` consumption growth, `dinve` investment growth, `dw` real wage growth, `labobs` log hours worked, `pinfobs` inflation and `robs` the nominal interest rate.

| File | Rows | Observations (rows 3 to the last row) |
|---|---|---|
| `msnk_data_full_data_set.mat` | 288 | 1947Q2–2018Q3 |
| `msnk_data_pre_great_recession.mat` | 245 | 1947Q2–2007Q4 |
| `msnk_data_pre_great_moderation.mat` | 133 | 1947Q2–1979Q4 |
| `msnk_data_great_moderation.mat` | 157 | 1980Q1–2018Q3 |

The first two rows of each of these files are zeros and are not used (`first_observation = 3`). The three shorter files are parts of the full file. Data files with the same name are the same in every folder. `Data/msnk_data.mat` and `RE/Dynare/msnk_data.mat` are the same file as `msnk_data_full_data_set.mat`.

The paper reports the estimates for the full data set. The sample that ends in 2007Q4 is the estimation sample of the forecasting exercise. The other two samples are not reported in the paper.

`Data/MSNK Data.xlsx` is the author's data workbook. Its sheet `Data` has the raw series, each named by its FRED identifier, the transformed series, and the seven observables. The observables in the workbook are equal to the series in `msnk_data_full_data_set.mat`. The other two sheets hold statistics of the data for the sample that ends in 2007Q4 and for the full data set. No script reads the workbook or writes the `.mat` files. The copy in this repository differs from the author's file in one respect: the folder path that Excel stores inside a workbook was removed.

### Starting values, priors and proposal covariance

- `<prefix>_parameters_<sample>.csv` has one row per estimated parameter, in the order of the parameter vector `theta`. The columns are the starting value, the code of the prior distribution, and its two hyperparameters. The codes are listed at the top of `log_prior_calculate.m`: 1 beta, 2 gamma, 3 normal, 4 inverse gamma, 5 uniform. The order of the rows is the order of the parameters in Tables 1 to 3 of the paper; in Table 3, read down the left half and then down the right half. `AL` has 34 parameters, `ALH` has 36 (the last two are the learning gain of type-B agents and the proportion of type-A agents), and `RE` has 33.
- `<prefix>_sigma_hat_<sample>.csv` is the covariance matrix of the Metropolis-Hastings proposal distribution. It is multiplied by the square of the scaling parameter `c`, which is set for each sample in `<prefix>_load_data_set.m`. A comment in the code says that these matrices were obtained from Dynare. The Dynare file describes the rational expectations version of the model, which does not have the learning gain parameters or the proportion of type-A agents; how the rows and columns for those parameters were obtained is not documented.
- The starting values in these files are not the values from which the first run of each chain started. In the `AL` and `ALH` files for which draws were saved, they are the starting values of one of the later runs of a chain. The starting values of every saved run are in its draws file. How the first starting values were chosen is not documented.

### Parameter values for the simulation, forecast and impulse response scripts

The simulation script and the impulse response script read `<prefix>_parameter_estimates.csv`. The forecast script reads `<prefix>_parameter_draws.csv`. Each file is one column of 36 values in the order of `theta`; in `AL` the last two values are 0 and 1. The values are posterior means of the author's saved chains. The results in the paper use posterior means from different chains, so each folder also has the other sets of values under their own names:

| File | Values | Used for |
|---|---|---|
| `ALH/msnk_alh_parameter_estimates.csv` | Posterior means, full data set (the values in Table 3) | ALH rows of Tables 8 and 9; ALH lines of Figures 10 to 16 |
| `ALH/msnk_alh_parameter_estimates_full_data_set.csv` | The same values | |
| `ALH/msnk_alh_parameter_estimates_pre_great_recession.csv` | Posterior means, 1947Q2–2007Q4 | ALH row of Table 4; ALH lines of Figures 2 to 9 |
| `ALH/msnk_alh_parameter_draws.csv` | Posterior means, 1947Q2–2007Q4 | ALH row of Table 7 |
| `ALH/msnk_alh_parameter_estimates_robustness.csv` | Posterior means, full data set, initial beliefs of zero | Appendix D |
| `AL/msnk_al_parameter_estimates.csv` | Posterior means, full data set | AL row of Table 4; AL lines of Figures 2 to 9 |
| `AL/msnk_al_parameter_estimates_full_data_set.csv` | The same values | |
| `AL/msnk_al_parameter_estimates_full_data_set_rounded.csv` | Posterior means, full data set, rounded to four decimal places | AL rows of Tables 8 and 9; AL lines of Figures 10 to 16 |
| `AL/msnk_al_parameter_estimates_pre_great_recession.csv` | Posterior means, 1947Q2–2007Q4 | |
| `AL/msnk_al_parameter_draws.csv` | Posterior means, 1947Q2–2007Q4 | AL row of Table 7 |
| `AL/msnk_al_parameter_estimates_robustness.csv` | Posterior means, full data set, initial beliefs of zero | Appendix D |

The values are given to nine decimal places. The files for Table 4 and Table 7 hold exactly the values that are stored in the author's saved result workspaces (see [Archived files](#archived-files)). In the `AL` full data set files the learning gain is 6.03772e-07, as in the author's saved workspace; in the rounded file it is 0.

In v1.0.0 the files `<prefix>_parameter_estimates.csv` and `<prefix>_parameter_draws.csv` held the robustness values; see [Versions](#versions).

### Archived files

The author's saved Metropolis-Hastings draws and saved result workspaces are archived on Harvard Dataverse: DATAVERSE_DOI_PENDING. There are 53 files, about 837 MB in total: 45 draws files (428 MB) and 8 result workspaces (409 MB). The archive has the folders `AL`, `ALH` and `RE`; to use the draws, put each file in the folder of the same name in this repository. `MANIFEST.csv` in the archive lists the size and SHA-256 checksum of every file.

**Draws.**

| Folder | Files | Sample and settings | Used for |
|---|---|---|---|
| `AL` | `msnk_al_mh_full_data_set_run_1.mat` to `_run_5.mat` | Full data set | Table 6; AL rows of Tables 4, 8 and 9; AL lines of Figures 2 to 16 |
| `AL` | `msnk_al_mh_pre_great_recession_run_1.mat` to `_run_5.mat` | 1947Q2–2007Q4 | AL row of Table 7 |
| `AL` | `msnk_al_mh_full_data_set_robust_run_1.mat` to `_run_5.mat` | Full data set, initial beliefs of zero | Appendix D |
| `ALH` | `msnk_alh_mh_full_data_set_run_1.mat` to `_run_5.mat` | Full data set | Tables 3 and 6; Figure 1; ALH rows of Tables 8 and 9; ALH lines of Figures 10 to 16 |
| `ALH` | `msnk_alh_mh_pre_great_recession_run_1.mat` to `_run_5.mat` | 1947Q2–2007Q4 | ALH rows of Tables 4 and 7; ALH lines of Figures 2 to 9 |
| `ALH` | `msnk_alh_mh_full_data_set_robustness_run_1.mat` to `_run_5.mat` | Full data set, initial beliefs of zero | Appendix D |
| `ALH` | `msnk_alh_mh_great_moderation_run_1.mat` to `_run_8.mat` | 1980Q1–2018Q3 | Not reported in the paper |
| `ALH` | `msnk_alh_mh_pre_great_moderation_run_1.mat` to `_run_4.mat` | 1947Q2–1979Q4 | Not reported in the paper |
| `RE` | `msnk_re_mh_run_1.mat` to `_run_3.mat` | 1947Q2–2007Q4 | Not reported in the paper |

Each draws file is the MATLAB workspace saved after one run of the Metropolis-Hastings step of the estimation script. A run has 100,000 draws, except `msnk_alh_mh_pre_great_moderation_run_1.mat`, which has 200,000. The main variables are:

| Variable | Content |
|---|---|
| `mh_theta` | The draws, one row per draw and one column per parameter |
| `mh_theta_log_prior`, `mh_theta_log_likelihood`, `mh_theta_log_posterior_kernel` | Log prior, log likelihood and log posterior kernel of each draw |
| `theta` | Starting values of the run |
| `seed`, `c`, `Sigma_hat` | Random number seed, scaling parameter and proposal covariance matrix of the run |
| `acceptance_rate` | Acceptance rate of the run |
| `data`, `data_set_identifier`, `prior_information` | Data, sample and priors of the run |

The runs of a group form one chain: each run starts from the last draw of the run before it, rounded to nine decimal places. No script reads these files; [How to replicate](#how-to-replicate) gives the commands that do.

**Result workspaces.** Each is the MATLAB workspace that the author saved after a simulation script or a forecast script had run. No script reads them.

| File (in `AL` with `<prefix>` = `msnk_al`, in `ALH` with `msnk_alh`) | Content |
|---|---|
| `<prefix>_results_simulation.mat` | Simulation behind Table 4 and Figures 2 to 9: 10,000 replications, seed 123 |
| `<prefix>_results_forecast.mat` | Forecast behind Table 7 |
| `<prefix>_results_simulation_robustness.mat`, `<prefix>_results_forecast_robustness.mat` | The same with the settings and parameter values of Appendix D |

The variable `theta` in each workspace holds the parameter values of that run. The results are in the variables described in steps 3 and 4 below.

## How to replicate

### Settings of the stored code

The code is stored with the settings of the main text of the paper: initial beliefs equal to the HEE values, a horizon of 20 quarters in the impulse response scripts, and 10,000 replications with random number seed 123 in the simulation and forecast scripts. These settings differ from v1.0.0, which had the settings of the robustness check in Appendix D; [Versions](#versions) lists the lines that were changed.

Two things still have to be set by hand:

- **Parameter values.** Table 4 for `ALH` and Tables 8 and 9 for `AL` need a different parameter file from the one that is stored as the default; see step 2.
- **Estimation settings.** The sample, the seed, the scaling parameter and the starting values in the estimation files are those of the last run that the author made, not those of the first run of a chain; see step 1.

### Step 1. Estimation (Tables 3 and 6, Figure 1)

The posterior distribution of each model is a chain of 500,000 draws that was built from five runs of 100,000 draws. The estimation script does not save or load draws. The author ran its Metropolis-Hastings section five times and saved the workspace by hand after each run. The part of the script after that section expects the workspace variables `mh_theta_1` to `mh_theta_5` and the matching `mh_theta_log_prior_*`, `mh_theta_log_likelihood_*` and `mh_theta_log_posterior_kernel_*`, which no script creates. Run from top to bottom, the script therefore makes its draws and then stops at line 60 with the error `Unrecognized function or variable 'mh_theta_1'`.

**From the saved draws.** Put the draws files in the folder, change to that folder and run the following. The example is for the full data set in `ALH`; for `AL` use `'msnk_al_mh_full_data_set_run_%d.mat'`.

```matlab
mh_theta_all = []; log_prior_all = []; log_likelihood_all = []; log_posterior_all = [];
for k = 1:5
    S = load(sprintf('msnk_alh_mh_full_data_set_run_%d.mat',k));
    mh_theta_all = [mh_theta_all; S.mh_theta];
    log_prior_all = [log_prior_all; S.mh_theta_log_prior];
    log_likelihood_all = [log_likelihood_all; S.mh_theta_log_likelihood];
    log_posterior_all = [log_posterior_all; S.mh_theta_log_posterior_kernel];
end
[estimates_point,estimates_interval] = bayesian_estimates(mh_theta_all,0.1);
log_marginal_likelihood = modified_harmonic_mean(mh_theta_all,log_prior_all,log_likelihood_all,0.95);
```

These are the calculations of the last part of the estimation script, with no draws discarded (`burn_proportion = 0`).

- Table 3: `estimates_point(1,:)` is the posterior mean of each parameter and the two rows of `estimates_interval` are the 5th and 95th percentiles, from the `ALH` full data set chain.
- Table 6: `log_marginal_likelihood` from the full data set chain of each model.
- Figure 1: `msnk_alh_posterior_distributions_learning(mh_theta_all)` with the `ALH` full data set chain.

**Running the estimation again.** Each run is one execution of the estimation script up to the error described above, followed by a `save` of the workspace before anything else is run, for example:

```matlab
save('msnk_alh_mh_full_data_set_run_1.mat');
```

Before each run, set:

- `data_set_identifier` in the estimation script: 4 for the full data set, 3 for the sample that ends in 2007Q4.
- `seed` in the estimation script: 123, 234, 345, 456 and 567 for runs 1 to 5.
- The scaling parameter `c` for that sample in `<prefix>_load_data_set.m`:

  | Chain | `c` in runs 1 to 5 | Stored value |
  |---|---|---|
  | `ALH`, full data set | 0.0015 in every run | 0.001 |
  | `ALH`, 1947Q2–2007Q4 | 0.002 in every run | 0.002 |
  | `AL`, full data set | 0.0005, 0.0001, 0.0003, 0.0003, 0.0003 | 0.0003 |
  | `AL`, 1947Q2–2007Q4 | 0.002, 0.002, 0.001, 0.0007, 0.0009 | 0.0015 |

- The starting values in the first column of `<prefix>_parameters_<sample>.csv`. For run 1 they are the variable `theta` in the author's draws file for run 1. For each later run they are the last draw of the run before it, rounded to nine decimal places.

The seed, `c`, starting values and acceptance rate of every one of the author's runs are stored in its draws file, including the runs for Appendix D and for the samples that the paper does not report.

### Step 2. Parameter values for the other scripts

The table under [Parameter values](#parameter-values-for-the-simulation-forecast-and-impulse-response-scripts) lists the file that each result needs. The stored default files serve Table 7 and Table 4 in `AL`, and Table 7 and Tables 8 and 9 in `ALH`. For the other two results, copy the named file over the default before running the script:

```matlab
% In ALH, before the simulation script (Table 4, Figures 2 to 9)
copyfile('msnk_alh_parameter_estimates_pre_great_recession.csv','msnk_alh_parameter_estimates.csv');
% In AL, before the impulse response script (Tables 8 and 9, Figures 10 to 16)
copyfile('msnk_al_parameter_estimates_full_data_set_rounded.csv','msnk_al_parameter_estimates.csv');
```

To restore a default, copy `<prefix>_parameter_estimates_full_data_set.csv` over `<prefix>_parameter_estimates.csv`.

The files can be written again from the saved draws. Build the chain as in step 1 with the file names of that chain and write the posterior means; the last line of step 1, which calculates the log marginal likelihood, can be left out. The file names for the sample that ends in 2007Q4 are `'msnk_alh_mh_pre_great_recession_run_%d.mat'` and `'msnk_al_mh_pre_great_recession_run_%d.mat'`.

```matlab
% ALH
writematrix(round(estimates_point(1,:)',9),'msnk_alh_parameter_estimates.csv');
% AL
writematrix([round(estimates_point(1,:)',9);0;1],'msnk_al_parameter_estimates.csv');
% AL, for Tables 8 and 9 and Figures 10 to 16
writematrix([round(estimates_point(1,:)',4);0;1],'msnk_al_parameter_estimates.csv');
```

### Step 3. Simulation (Table 4, Figures 2 to 9)

Run `<prefix>_main_simulation.m`; in `ALH`, copy the parameter file first as described in step 2. The script simulates 343 periods, discards the first 100, and repeats this 10,000 times with random number seed 123. The results are medians across the replications:

| Result | Workspace variables |
|---|---|
| Table 4, mean and standard deviation | `results_<variable>_mean`, `results_<variable>_sd` |
| Table 4, relative standard deviation | `results_rel_<variable>` |
| Figure 2, autocorrelations at lags 1 to 10 | `results_<variable>_acf` |
| Figures 3 to 9, cross-correlations at lags −5 to 5 | `results_ccor_<variable 1>_<variable 2>` |

`<variable>` is `dy`, `dc`, `dinve`, `dw`, `labobs`, `pinfobs` or `robs`, in the order of the columns of Table 4.

The "Data" row of Table 4 and the "Data" lines of the figures come from the full data set. `Data/msnk_data_stats.m` calculates them: the variables `<variable>_mean`, `<variable>_sd`, `<variable>_acf` and `ccor_<variable 1>_<variable 2>`.

**Figures 2 to 9.** `Figures/ACF/figures_acf.m` draws Figure 2 and `Figures/Cross Correlations/figures_cross_correlations.m` draws Figures 3 to 9. Each script loads the `.mat` file next to it, which holds the series for the data and for the two models, with names such as `dy_al` (Figure 2) and `labobs_dw_alh` (Figures 3 to 9). The author copied these series by hand from the workspaces of the simulation scripts and of `msnk_data_stats.m`; no script writes the two `.mat` files. One series in `cross_correlations_data.mat` is not the series that the simulation gives; see **Figure 7** under [Verification](#verification). Table 5 is the author's reading of Figures 3 to 9 and is not calculated by the code.

### Step 4. Forecasts (Table 7)

Run `<prefix>_main_forecast.m`. It generates 10,000 replications of the 43 quarters 2008Q1–2018Q3 with random number seed 123 and takes the median across replications as the point forecast. The root mean square errors are in the structure `rmse`, with the fields `dy`, `dc`, `dinve`, `dw`, `labobs`, `pinfobs` and `robs` in the order of the columns of Table 7.

### Step 5. Impulse responses and variance decompositions (Figures 10 to 16, Tables 8 and 9)

Run `<prefix>_main_irf_fevd.m`; in `AL`, copy the parameter file first as described in step 2. The script uses no random numbers.

- Impulse responses: `resp_<shock>_<variable>` holds periods 0 to 20. `<shock>` is `a` productivity, `b` risk premium, `g` exogenous spending, `qs` investment-specific technology, `ms` monetary policy, `spinf` price markup or `sw` wage markup. The variables in the figures are `y`, `c`, `inve`, `w`, `lab`, `pinf` and `r`. The script draws its own figures of the responses; they are not the figures of the paper, which show both models in one panel.
- Variance decompositions: for horizon `h`, `fevd_<variable>(h+1,8)` is the forecast error variance and `fevd_<variable>_prop(h+1,1:7)` are the shares of the seven shocks in the order above, which is the order of the columns of Tables 8 and 9. Table 8 uses row 2 and Table 9 uses row 21. The rows of the tables are `y`, `c`, `inve`, `w`, `lab`, `pinf` and `r`.

**Figures 10 to 16.** `Figures/IRF/figures_irf.m` draws them from `irf_data.mat`, which holds the responses of the two models with names such as `a_y_al` (`<shock>_<variable>_<model>`). The author copied these series by hand from the workspaces of the impulse response scripts.

All main scripts start with `clear`, so copy the values that you need before running the next script.

### Appendix D

Appendix D describes results with initial beliefs of zero and has no table. For this configuration:

1. In `AL/msnk_alh_initialize_learning.m` and in `ALH/msnk_alh_initialize_learning.m`, put a comment sign in front of each of lines 37 to 40, which set the initial beliefs to the HEE values:

   ```matlab
   A(:,:,1) = [hee.A_1_bar,hee.A_2_bar];
   A(:,:,2) = [hee.A_1_bar,hee.A_2_bar];
   B(:,:,1) = hee.B_bar;
   B(:,:,2) = hee.B_bar;
   ```

   The file is used by the estimation, simulation, forecast and impulse response scripts of both folders.

2. Copy `<prefix>_parameter_estimates_robustness.csv` over `<prefix>_parameter_estimates.csv` and over `<prefix>_parameter_draws.csv`.

The scaling parameter `c` was 0.001 in every `ALH` robustness run and 0.00008, 0.0005, 0.0001, 0.0003 and 0.0003 in the five `AL` robustness runs.

### Run time, memory and disk space

Times are from the test machine (a 2020s desktop), with up to nine MATLAB sessions running at the same time.

| Step | Time |
|---|---|
| One estimation run of 100,000 draws | roughly 6 hours (extrapolated from 200 draws, which took 45 seconds) |
| One chain of five runs | roughly 30 hours; the runs cannot be made at the same time, because each starts where the one before it ended |
| Posterior means, intervals and log marginal likelihood from a saved chain | 5.5 to 8 minutes (measured) |
| Simulation, 10,000 replications | 25 to 35 minutes (measured) |
| Forecast | 2.5 to 4.5 minutes with up to six sessions running; 14 minutes for `ALH` with nine (measured) |
| Impulse responses and variance decompositions | a few seconds (measured) |

A saved draws file takes 4 to 17 MB. The workspace after a simulation or a forecast takes about 50 MB if it is saved. Memory use was not measured.

## Verification

Checked on 18 December 2026 with MATLAB R2025a on Windows 11, on a copy of this repository with the author's saved draws. The estimation was not run in full; see **Estimation** below. "The author's records" are the saved draws and saved result workspaces (see [Archived files](#archived-files)), the figure data in `Figures`, and the author's results workbooks, which are not part of this repository.

| Result | Status | How it was checked |
|---|---|---|
| Tables 1 and 2 | Agree with the code, with one exception; see below | Prior type, mean and standard deviation implied by the hyperparameters in `msnk_alh_parameters_full_data_set.csv` |
| Table 3 | Reproduced: 108 of 108 values | Step 1 with the saved `ALH` full data set chain |
| Figure 1 | Reproduced; compared by eye | `msnk_alh_posterior_distributions_learning.m` with the same chain |
| Table 4, Data row | Reproduced: 20 of 20 values | `Data/msnk_data_stats.m` |
| Table 4, AL row | Reproduced: 20 of 20 values | Step 3, as stored |
| Table 4, ALH row | 17 of 20 values reproduced; the other three differ by at most 0.0014; see below | Step 3 |
| Figures 2 to 9 | The figure scripts run. The series in the figure data are equal to the author's saved results, except one line of Figure 7; see below | `Figures` scripts; figure data against the saved result workspaces |
| Table 5 | Not checked; it is not calculated by the code | |
| Table 6 | Reproduced: 2 of 2 values | Step 1 with the saved full data set chains: −2131.618 (AL) and −2073.436 (ALH) |
| Table 7 | Reproduced: 14 of 14 values | Step 4, as stored |
| Tables 8 and 9 | Reproduced: 224 of 224 values | Step 5 |
| Figures 10 to 16 | The figure script runs. The values behind the figures are reproduced | `Figures/IRF/figures_irf.m`; step 5 output against the figure data: all 98 response series agree to within 1e-13 |
| Appendix D | The statement that about 55 percent of agents are type A is reproduced (posterior mean 0.5508) | Step 1 with the saved `ALH` robustness chain |

"Reproduced" means equal at the number of decimal places printed in the paper. The tables of the paper were read from the published article and from the author's final manuscript.

**Estimation.** No estimation run was made in full. For each of the 45 saved runs, the first 200 draws were made again in R2025a from the starting values, seed, scaling parameter and proposal covariance matrix stored in the draws file, with the initial beliefs that belong to the run. In all 45 runs the 200 draws are identical to the saved draws. With the proposal covariance matrix taken from the `sigma_hat` file in this repository instead, the 200 draws agree with the saved draws to within 2e-15 and the same candidates are accepted (six runs tested); the matrix that `nearestSPD.m` returns in R2025a differs from the saved one by at most 5e-16. Whether a full run of 100,000 draws stays on the saved chain was not tested. Every run after the first starts from the last draw of the run before it, rounded to nine decimal places; this was checked for all chains except between runs 1 to 4 of the great moderation chain.

**Steps run as written.** Step 1 was run as written for the full data set chains of `AL` and `ALH`. Steps 3, 4 and 5 were run on a fresh copy of this repository as it is stored, with the two `copyfile` commands of step 2 where a step needs them. The simulations were run in one piece with 10,000 replications.

**Parameter values behind the tables.** The parameter values in step 2 were identified by comparing the values stored in the author's saved result workspaces with the posterior means of the saved chains. They differ from what the paper says in two places:

- The paper says that the models are simulated with the estimated parameters, and Table 3 reports the estimates for the full data set. The ALH row of Table 4 and the ALH lines of Figures 2 to 9 were calculated with the posterior means from the sample that ends in 2007Q4, not with the values in Table 3. For example, the trend growth rate is 0.4794 in those runs and 0.4235 in Table 3, and the proportion of type-A agents is 0.5218 and 0.5604. The AL row was calculated with the posterior means from the full data set. The paper also says that the 243 simulated periods are the number of periods in the data set used in the estimation; 243 is the length of the sample that ends in 2007Q4, and the full data set has 286 observations. With the values in Table 3 (the stored default file) the simulation gives a different ALH row: means 0.4241, 0.4242, 0.4206, 0.4238, 0.2652, 0.8198 and 1.7810, and standard deviations 1.0204, 0.8320, 2.8863, 0.7993, 3.1219, 0.8472 and 1.1603, in the order of the columns of Table 4.
- The AL rows of Tables 8 and 9 and the AL lines of Figures 10 to 16 were calculated with the posterior means rounded to four decimal places. With unrounded means, 67 of the 112 AL values in the two tables are reproduced and the others differ in the last one or two printed digits.

**Table 4.** The AL simulation as stored gives the 20 values of the AL row, and all of its results are equal to the author's saved results to within 1e-12. In the ALH row three values differ from the paper: the mean of inflation (0.7634 against 0.7630), the mean of the nominal interest rate (1.6433 against 1.6419) and the relative standard deviation of investment growth (2.0083 against 2.0082). In an earlier check, in which the same simulation was run in six parts, 9,998 of the 10,000 replications agreed with the author's saved replications to within 1e-6. The other two are replications in which the simulated interest rate reaches values above 10,000, and they come out differently in R2025a. The results are medians, and these two replications are enough to move a few of them in the fourth decimal place.

**Figure 7.** In the figure data, the AL line in the output growth panel of Figure 7 (cross-correlations of log hours worked) holds the cross-correlations of log hours worked with real wage growth: `labobs_dy_al` is equal to `labobs_dw_al`. The same line therefore appears in the output growth panel and in the real wage growth panel of the published figure. The author's saved results and the new run both give a different series for log hours worked and output growth: from 0.295 at lag −5 to −0.193 at lag 5, against 0.072 to 0.025 in the figure data. The log hours worked panel of Figure 3 (cross-correlations of output growth) shows the same pair of variables with the lags reversed, and its AL line is equal to the saved results. The other 83 model series of Figures 3 to 9 and all 14 model series of Figure 2 are equal to the author's saved results. The figure data are stored as the author made them. Table 5 was not re-evaluated.

**Table 1.** Table 1 gives 3.7 as the prior standard deviation of σ_c. The code uses a normal prior with mean 1.5 and standard deviation 0.375 for this parameter. All other entries of Tables 1 and 2 agree with the code.

**Other scripts.**

- `msnk_al_main_estimation.m` and `msnk_alh_main_estimation.m`, run with 200 draws, stop at line 60 as described in step 1.
- `msnk_re_estimation.m` runs without error with 200 draws. Its sections after the Metropolis-Hastings step are commented out.
- The histogram, trace plot, recursive mean plot and convergence diagnostic functions run without error on the saved full data set chains in `AL` and `ALH` and on the saved chain in `RE`.

**Not tested.** A full estimation run; the chains for the samples that the paper does not report, beyond their first 200 draws; the configuration of Appendix D, other than the posterior means and the log marginal likelihoods of the robustness chains (−2891.146 for AL and −2372.234 for ALH); the code on macOS or Linux.

## Dynare files

`RE/Dynare/msnk.mod` is a Dynare model file for the rational expectations version of the model. It is not needed to produce the tables or figures. The four `.mat` files next to it are the data files that its `estimation` commands name. As stored, the active command searches for the posterior mode with the 1980Q1–2018Q3 sample (`datafile=msnk_data_great_moderation`, `mh_replic=0`, `mode_compute=6`). The commands for the other samples, and commands for Metropolis-Hastings runs of 1,000,000 draws, are commented out.

The file was tried with Dynare 6.5 and MATLAB R2025a. It is preprocessed without error, the Blanchard-Kahn rank condition is verified, and the mode search starts. The run was stopped after ten minutes, before the mode search had finished, so its results were not compared with anything. The Dynare version that the author used is not recorded.

## Third-party code

These files were written by others and are included because the code calls them. They are not covered by the license of this repository; the rights remain with their authors.

- `nearestSPD.m`, by John D'Errico, distributed on the MATLAB Central File Exchange (`AL` and `ALH`). It implements a method of Nicholas J. Higham.
- `apm.m`, `momentg.m` and `chis_prb.m`, by James P. LeSage (`AL`, `ALH` and `RE`). The headers of the first two say that they draw on MATLAB programs by Siddhartha Chib.
- `acf.m` (`AL`, `ALH` and `Data`). The file names no author. It appears to be the function of the same name by Calvin Price on the MATLAB Central File Exchange; this was not confirmed.
- `gewconv_diagnostic.m` (`AL`, `ALH` and `RE`). The file names no author; its comments refer to the defaults of Dynare.

`matrix_quadratic_solve.m` is the author's function. Its header says that the solution method is from Harald Uhlig's "A Toolkit for Analyzing Nonlinear Dynamic Stochastic Models Easily" and that it uses the code from the MATLAB files that accompany that paper.

## Versions

- **v1.0.0** is the code as it was when the paper was published. It has the settings and parameter values of the robustness check in Appendix D, not those of the main text.
- Changes since v1.0.0:
  - **Settings.** Four settings were changed to those of the main text. No other line of code was changed.
    - `AL/msnk_alh_initialize_learning.m` and `ALH/msnk_alh_initialize_learning.m`: the comment signs were removed from lines 37 to 40, so that the initial beliefs are the HEE values.
    - `ALH/msnk_alh_main_irf_fevd.m`: `T = 20` (was 10).
    - `AL/msnk_al_main_simulation.m`: `number_simulations = 10000` (was 1000) and `seed = 123` (was 12).
  - **Parameter values.** `<prefix>_parameter_estimates.csv` and `<prefix>_parameter_draws.csv` in `AL` and `ALH` now hold the values of the main text. The values that they held in v1.0.0 are in `<prefix>_parameter_estimates_robustness.csv`. The other named parameter files were added.
  - **Added.** The folder `RE`: the rational expectations code and its input files, the Dynare model file and the data files that the Dynare file names. `RE/recursive_mean.m`, a copy of the file in `ALH`, which `msnk_re_recursive_mean_plots.m` calls. The folders `Data` and `Figures`. This README, a license, a citation file and a `.gitignore` file.
  - **Removed.** `AL/testing.m` (a few lines of scratch code) and `ALH/parameter_draws.csv` (a table of numbers), which no file used. `ALH/histograms.eps` (Figure 1 as a figure file) and `ALH/histograms_pre_great_moderation.eps` (the same kind of figure for a sample that the paper does not report); Figure 1 can be drawn as described in step 1.

## Citation

If you use this code, please cite the paper above. Citation metadata is in `CITATION.cff`.

## License

The author's code is released under the MIT License; see `LICENSE`. See [Third-party code](#third-party-code) for the files it does not cover.
