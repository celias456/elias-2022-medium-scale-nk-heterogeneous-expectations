% Medium-Scale New Keynesian model with Heterogeneous Expectations
% Calculates statistics of the data set

%%

clear
clc

%%
% Load the data set
% load('msnk_data_pre_great_recession.mat','dy','dc','dinve','dw','labobs','pinfobs','robs');
load('msnk_data.mat','dy','dc','dinve','dw','labobs','pinfobs','robs');

dy = dy(3:end);
dc = dc(3:end);
dinve = dinve(3:end);
dw = dw(3:end);
labobs = labobs(3:end);
pinfobs = pinfobs(3:end);
robs = robs(3:end);

data = [dy,dc,dinve,dw,labobs,pinfobs,robs]; 

%% Calculate statistics

%Real GDP growth
dy_mean = mean(dy);
dy_var = var(dy);
dy_sd = sqrt(dy_var);
dy_acf = acf(dy,10);

%Consumption growth
dc_mean = mean(dc);
dc_var = var(dc);
dc_sd = sqrt(dc_var);
dc_acf = acf(dc,10);

%Investment growth
dinve_mean = mean(dinve);
dinve_var = var(dinve);
dinve_sd = sqrt(dinve_var);
dinve_acf = acf(dinve,10);

%Real wage growth
dw_mean = mean(dw);
dw_var = var(dw);
dw_sd = sqrt(dw_var);
dw_acf = acf(dw,10);

%Hours worked
labobs_mean = mean(labobs);
labobs_var = var(labobs);
labobs_sd = sqrt(labobs_var);
labobs_acf = acf(labobs,10);

%Inflation
pinfobs_mean = mean(pinfobs);
pinfobs_var = var(pinfobs);
pinfobs_sd = sqrt(pinfobs_var);
pinfobs_acf = acf(pinfobs,10);

%Nominal interest rate
robs_mean = mean(robs);
robs_var = var(robs);
robs_sd = sqrt(robs_var);
robs_acf = acf(robs,10);

%Relative standard deviation (to output growth)
rel_dy = dy_sd/dy_sd;
rel_dc = dc_sd/dy_sd;
rel_dinve = dinve_sd/dy_sd;
rel_dw = dw_sd/dy_sd;
rel_labobs = labobs_sd/dy_sd;
rel_pinfobs = pinfobs_sd/dy_sd;
rel_robs = robs_sd/dy_sd;

%% Correlation matrix
correlation_matrix = corrcoef(data);

%% Cross-Correlations

%Create storage

%Output growth
ccor_dy_dc = zeros(10,1);
ccor_dy_dinve = zeros(10,1);
ccor_dy_dw = zeros(10,1);
ccor_dy_labobs = zeros(10,1);
ccor_dy_pinfobs = zeros(10,1);
ccor_dy_robs = zeros(10,1);

%Consumption growth
ccor_dc_dy = zeros(10,1);
ccor_dc_dinve = zeros(10,1);
ccor_dc_dw = zeros(10,1);
ccor_dc_labobs = zeros(10,1);
ccor_dc_pinfobs = zeros(10,1);
ccor_dc_robs = zeros(10,1);

%Investment growth
ccor_dinve_dy = zeros(10,1);
ccor_dinve_dc = zeros(10,1);
ccor_dinve_dw = zeros(10,1);
ccor_dinve_labobs = zeros(10,1);
ccor_dinve_pinfobs = zeros(10,1);
ccor_dinve_robs = zeros(10,1);

%Real wage growth
ccor_dw_dy = zeros(10,1);
ccor_dw_dc = zeros(10,1);
ccor_dw_dinve = zeros(10,1);
ccor_dw_labobs = zeros(10,1);
ccor_dw_pinfobs = zeros(10,1);
ccor_dw_robs = zeros(10,1);

%Hours worked
ccor_labobs_dy = zeros(10,1);
ccor_labobs_dc = zeros(10,1);
ccor_labobs_dinve = zeros(10,1);
ccor_labobs_dw = zeros(10,1);
ccor_labobs_pinfobs = zeros(10,1);
ccor_labobs_robs = zeros(10,1);

%Inflation
ccor_pinfobs_dy = zeros(10,1);
ccor_pinfobs_dc = zeros(10,1);
ccor_pinfobs_dinve = zeros(10,1);
ccor_pinfobs_dw = zeros(10,1);
ccor_pinfobs_labobs = zeros(10,1);
ccor_pinfobs_robs = zeros(10,1);

%Nominal interest rate
ccor_robs_dy = zeros(10,1);
ccor_robs_dc = zeros(10,1);
ccor_robs_dinve = zeros(10,1);
ccor_robs_dw = zeros(10,1);
ccor_robs_labobs = zeros(10,1);
ccor_robs_pinfobs = zeros(10,1);

for k = 1:11
    
    %Output growth
    ccor_dy_dc(k) = cross_correlation(dy,dc,k-6);
    ccor_dy_dinve(k) = cross_correlation(dy,dinve,k-6);
    ccor_dy_dw(k) = cross_correlation(dy,dw,k-6);
    ccor_dy_labobs(k) = cross_correlation(dy,labobs,k-6);
    ccor_dy_pinfobs(k) = cross_correlation(dy,pinfobs,k-6);
    ccor_dy_robs(k) = cross_correlation(dy,robs,k-6);
    
    %Consumption growth
    ccor_dc_dy(k) = cross_correlation(dc,dy,k-6);
    ccor_dc_dinve(k) = cross_correlation(dc,dinve,k-6);
    ccor_dc_dw(k) = cross_correlation(dc,dw,k-6);
    ccor_dc_labobs(k) = cross_correlation(dc,labobs,k-6);
    ccor_dc_pinfobs(k) = cross_correlation(dc,pinfobs,k-6);
    ccor_dc_robs(k) = cross_correlation(dc,robs,k-6);
    
    %Investment growth
    ccor_dinve_dy(k) = cross_correlation(dinve,dy,k-6);
    ccor_dinve_dc(k) = cross_correlation(dinve,dc,k-6);
    ccor_dinve_dw(k) = cross_correlation(dinve,dw,k-6);
    ccor_dinve_labobs(k) = cross_correlation(dinve,labobs,k-6);
    ccor_dinve_pinfobs(k) = cross_correlation(dinve,pinfobs,k-6);
    ccor_dinve_robs(k) = cross_correlation(dinve,robs,k-6);
    
    %Real wage growth
    ccor_dw_dy(k) = cross_correlation(dw,dy,k-6);
    ccor_dw_dc(k) = cross_correlation(dw,dc,k-6);
    ccor_dw_dinve(k) = cross_correlation(dw,dinve,k-6);
    ccor_dw_labobs(k) = cross_correlation(dw,labobs,k-6);
    ccor_dw_pinfobs(k) = cross_correlation(dw,pinfobs,k-6);
    ccor_dw_robs(k) = cross_correlation(dw,robs,k-6);
    
    %Hours worked
    ccor_labobs_dy(k) = cross_correlation(labobs,dy,k-6);
    ccor_labobs_dc(k) = cross_correlation(labobs,dc,k-6);
    ccor_labobs_dinve(k) = cross_correlation(labobs,dinve,k-6);
    ccor_labobs_dw(k) = cross_correlation(labobs,dw,k-6);
    ccor_labobs_pinfobs(k) = cross_correlation(labobs,pinfobs,k-6);
    ccor_labobs_robs(k) = cross_correlation(labobs,robs,k-6);
    
    %Inflation
    ccor_pinfobs_dy(k) = cross_correlation(pinfobs,dy,k-6);
    ccor_pinfobs_dc(k) = cross_correlation(pinfobs,dc,k-6);
    ccor_pinfobs_dinve(k) = cross_correlation(pinfobs,dinve,k-6);
    ccor_pinfobs_dw(k) = cross_correlation(pinfobs,dw,k-6);
    ccor_pinfobs_labobs(k) = cross_correlation(pinfobs,labobs,k-6);
    ccor_pinfobs_robs(k) = cross_correlation(pinfobs,robs,k-6);
    
    %Nominal interest rate
    ccor_robs_dy(k) = cross_correlation(robs,dy,k-6);
    ccor_robs_dc(k) = cross_correlation(robs,dc,k-6);
    ccor_robs_dinve(k) = cross_correlation(robs,dinve,k-6);
    ccor_robs_dw(k) = cross_correlation(robs,dw,k-6);
    ccor_robs_labobs(k) = cross_correlation(robs,labobs,k-6);
    ccor_robs_pinfobs(k) = cross_correlation(robs,pinfobs,k-6);
    
end

