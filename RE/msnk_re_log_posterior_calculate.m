function [log_prior,log_likelihood,log_posterior,hee,A,B,s,error_count] = msnk_re_log_posterior_calculate(number_endogenous_variables,number_exogenous_variables,number_aux_variables,number_observed_variables,number_state_variables,data,theta,prior_information,Sigma_u_sd,first_observation)
%Calculates the value of the log posterior kernel of the Medium Scale New
%Keynesian model with heterogeneous expectations

% Input:
% number_endogenous_variables: number of endogenous variables
% number_exogenous_variables: number of exogenous variables
% number_aux_variables: number of auxiliary variables
% number_observed_variables: number of observed variables
% number_state_variables: number of state variables in state-space system
% data: matrix of data
% theta: column vector of parameters
% prior_information: matrix of prior information
% Sigma_u_sd: standard deviation of measurement error
% first_observation: first observation to use in the data set

% Output:
% log_prior: value of log prior
% log_likelihood: value of log likelihood
% log_posterior: value of log posterior kernel
% hee: structure with four elements:
    %hee.A_1_bar: HEE expressions for the coefficients on agent-type A's endogenous variable regressors
    %hee.A_2_bar: HEE expressions for the coefficients on agent-type A's exogenous variable regressors
    %hee.B_bar: HEE expressions for the coefficients on agent-type B's exogenous variable regressor
    %hee.solution: equals 1 if solution is unique and stable, 0 otherwise
% A: matrix of beliefs for agent-type A
% B: matrix of beliefs for agent-type B
% s: matrix of values of the state variables over the T periods
%error_count: counts the number of iterations in which the beliefs had to be set to their previous period values
    %1st column is for NaNs or infinity in the S matrix
    %2nd column is for an S matrix that is not invertible (i.e., the solution doesn't exist)
    %3rd column is for a non-stationary S_1 matrix

%Default values for the components of the log posterior kernel
log_prior = -Inf;
log_likelihood = -Inf;
log_posterior = -Inf;

%Default values for agent beliefs
A = 0;
B = 0;

%Default value for state variables
s = 0;

%Default value for error count
error_count = 0;

%Number of observations in the data set
T = size(data,1);

%With the given parameter values, build the state-space matrices that aren't a function of agent beliefs and determine if the HEE solution is unique and stable
[H_1,hee,K_1,K_2,K_3,K_4,Sigma_epsilon,t,Psi_0,Psi_1,Psi_2,S_c] = msnk_al_build_state_space_matrices(number_endogenous_variables,number_exogenous_variables,number_aux_variables,number_observed_variables,number_state_variables,theta);

%Only calculate value of log posterior if the HEE solution is unique and stable
if hee.solution == 1 %HEE solution is unique and stable
    
    %Calculate value of log prior with the given parameter values
    log_prior = log_prior_calculate(theta,prior_information);
    
    %Initialize the adaptive learning algorithm
    [s,A,B,R_A,R_B,~,~,error_count] = msnk_alh_initialize_learning(number_endogenous_variables,number_exogenous_variables,number_state_variables,T,hee);
    
    % Initialize the State-space matrices
    S_1 = zeros(number_state_variables,number_state_variables,T);
    S_2 = zeros(number_state_variables,number_exogenous_variables,T);
    
    %Update the adaptive learning state-space matrices that are functions of agent beliefs with the given values of the parameters and the initial agent beliefs
    [S_1(:,:,2),S_2(:,:,2),~] = msnk_alh_update_state_space_matrices(number_endogenous_variables,number_exogenous_variables,number_aux_variables,number_state_variables,K_1,K_2,K_3,K_4,H_1,A(:,:,2),B(:,:,2),A(:,:,1),B(:,:,1));
    
    %Initialize the Kalman filter
    [s(:,2),P_initial,log_likelihood_values] = kalman_filter_initialize(number_state_variables,S_1(:,:,2),S_2(:,:,2),Sigma_epsilon,T);

    %Start Kalman filter algorithm; in this algorithm, the idea is to update the agent beliefs and the state-space matrices (i.e., the S_1, and S_2 matrices) and calculate the value of the log likelihood at each data point
    for period = first_observation:T
        [s(:,period),P,lik,~] = kalman_filter(data(period,:)',s(:,period-1),P_initial,S_1(:,:,period-1),S_c,S_2(:,:,period-1),Psi_0,Psi_1,Psi_2,t,Sigma_epsilon,Sigma_u_sd);
        
%         %Get the last two periods of the state variables
%         s_last_two_periods = [s(:,period-2),s(:,period-1)];
        
%         %Now update the agent beliefs (the dependent variables are last period's state variables) and the moment matrices
%         [A(:,:,period),B(:,:,period),R_A(:,:,period),R_B(:,:,period)] = msnk_re_update_beliefs(theta,s_last_two_periods,A(:,:,period-1),B(:,:,period-1),R_A(:,:,period-1),R_B(:,:,period-1));
          A(:,:,period) = A(:,:,period-1);
          B(:,:,period) = B(:,:,period-1);
        
        %Now use the updated beliefs to update the adaptive learning state-space matrices that are functions of agent beliefs
        [S_1(:,:,period),S_2(:,:,period),test] = msnk_alh_update_state_space_matrices(number_endogenous_variables,number_exogenous_variables,number_aux_variables,number_state_variables,K_1,K_2,K_3,K_4,H_1,A(:,:,period),B(:,:,period),A(:,:,period-1),B(:,:,period-1));

%         %Projection facility
%         %If test is equal to 1, then the S1 matrix is probably explosive which means something is wrong with the current period beliefs; set the beliefs and the moment matrices to the previous period values and update the state-space matrices
%         if test(1) == 1 || test(2) == 1 || test(3) == 1
%             A(:,:,period) = A(:,:,period-1);
%             B(:,:,period) = B(:,:,period-1);
%             R_A(:,:,period) = R_A(:,:,period-1);
%             R_B(:,:,period) = R_B(:,:,period-1);
%             [S_1(:,:,period),S_2(:,:,period),test] = msnk_alh_update_state_space_matrices(number_endogenous_variables,number_exogenous_variables,number_aux_variables,number_state_variables,K_1,K_2,K_3,K_4,H_1,A(:,:,period),B(:,:,period),A(:,:,period-1),B(:,:,period-1));
%         end
        
        %Update the MSE matrix for the next iteration
        P_initial = P;
        
%         %Record the errors for this iteration
%         error_count(period,:) = test;
        
        %Test the value of the likelihood for NaN values
        test_like = test_matrix_nan(lik);
        if test_like == 1
            lik = -Inf;
        end
        
        %Record the value of the likelihood for this iteration
        log_likelihood_values(period) = lik;
        
    end

    log_likelihood = sum(log_likelihood_values);

    % Calculate log posterior kernel
    log_posterior = log_prior + log_likelihood;
end

end

