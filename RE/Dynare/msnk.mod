%Medium Scale New Keynesian Model

%Endogenous Variables (31)
var 
rrf         ${r^{f}}$                   	(long_name='Real interest rate flexible price economy')
zcapf       ${z^{f}}$                   	(long_name='Capital utilization rate flexible price economy')
rkf         ${r^{k,f}}$                 	(long_name='Rental rate of capital flexible price economy')
kf          ${k^{s,f}}$                 	(long_name='Capital services flexible price economy')
invef       ${inv^{f}}$                 	(long_name='Investment flexible price economy')
pkf         ${q^{f}}$                   	(long_name='Real value of existing capital stock flexible price economy') 
cf          ${c^{f}}$                   	(long_name='Consumption flexible price economy') 
yf          ${y^{f}}$                   	(long_name='Output flexible price economy')
labf        ${l^{f}}$                   	(long_name='Hours worked flexible price economy')
wf          ${w^{f}}$                   	(long_name='Real wage flexible price economy')
kpf         ${k^{f}}$                   	(long_name='Capital stock flexible price economy')
mc          ${\mu_p}$                       (long_name='Gross price markup')
zcap        ${z}$                           (long_name='Capital utilization rate')
rk          ${r^{k}}$                       (long_name='Rental rate of capital')
k           ${k^{s}}$                       (long_name='Capital services')
inve        ${inv}$                         (long_name='Investment')
pk          ${q}$                           (long_name='Real value of existing capital stock')
c           ${c}$                           (long_name='Consumption')
y           ${y}$                           (long_name='Output') 
lab         ${l}$                           (long_name='Hours worked')
pinf        ${\pi}$                         (long_name='Inflation')
w           ${w}$                           (long_name='Real wage')
r           ${r}$                           (long_name='Nominal interest rate')
kp          ${k}$                           (long_name='Capital stock')
a           ${\varepsilon_a}$       		(long_name='Productivity shock process')
b           ${c_2*\varepsilon_t^b}$ 		(long_name='Risk premium shock process')
g           ${\varepsilon^g}$       		(long_name='Exogenous spending shock process')
qs          ${\varepsilon^i}$       		(long_name='Investment-specific technology shock process')
ms          ${\varepsilon^r}$       		(long_name='Monetary policy shock process') 
spinf       ${\varepsilon^p}$       		(long_name='Price markup shock process') 
sw          ${\varepsilon^w}$       		(long_name='Wage markup shock process') 

%Measurement equation variables (7)
dy          ${dlGDP}$                       (long_name='Output growth rate') 
dc          ${dlCONS}$                  	(long_name='Consumption growth rate') 
dinve       ${dlINV}$                       (long_name='Investment growth rate') 
dw          ${dlWAG}$                       (long_name='Wage growth rate')
labobs      ${lHOURS}$                      (long_name='log hours worked') 
pinfobs     ${dlP}$                         (long_name='Inflation')  
robs        ${FEDFUNDS}$                    (long_name='Federal funds rate')
;    

%Exogenous Variables (7)
varexo
ea          ${\eta^a}$                  	(long_name='Productivity shock')
eb          ${\eta^b}$                  	(long_name='Risk premium shock')
eg          ${\eta^g}$                  	(long_name='Exogenous spending shock')
eqs         ${\eta^i}$                  	(long_name='Investment-specific technology shock')
em          ${\eta^r}$                  	(long_name='Monetary policy shock')
epinf       ${\eta^{p}}$                	(long_name='Price markup shock')  
ew          ${\eta^{w}}$                	(long_name='Wage markup shock')
;  

%Paramaters (34)
parameters

%Fixed Parameters (5)
ctou 		${\delta}$                      (long_name='Depreciation rate')
cg          ${\frac{\bar g}{\bar y}}$       (long_name='Steady state spending-GDP ratio')
clandaw 	${\phi_w}$                      (long_name='Steady state gross markup wages')
curvp		${\varepsilon_p}$               (long_name='Curvature parameter of the Kimball aggregator in the goods market')
curvw  		${\varepsilon_w}$               (long_name='Curvature parameter of the Kimball aggregator in the labor market')

%Estimated Parameters (26)
csadjcost	${\varphi}$                     (long_name='Steady state elasticity of the capital adjustment cost function')
csigma 		${\sigma_c}$                    (long_name='Intertemporal elasticity of substitution')
chabb 		${\lambda}$                     (long_name='External habit parameter')
cprobw		${\xi_w}$                       (long_name='Degree of wage stickiness')
csigl 		${\sigma_l}$                    (long_name='Elasticity of labor supply with respect to the real wage')
cprobp 		${\xi_p}$                       (long_name='Degree of price stickiness')
cindw 		${\iota_w}$                     (long_name='Degree of wage indexation')
cindp 		${\iota_p}$                     (long_name='Degree of price indexation')
czcap 		${\psi}$                        (long_name='Capacity utilization elasticity')
cfc 		${\phi_p}$                      (long_name='One plus the fixed costs of production')
crpi 		${r_{\pi}}$                     (long_name='Monetary policy rule sensitivity to current inflation')
crr 		${\rho}$                        (long_name='Interest rate persistence')
cry 		${r_{y}}$                       (long_name='Monetary policy rule sensitivity to current output gap')
crdy 		${r_{\Delta y}}$                (long_name='Monetary policy rule sensitivity to change in output gap')
constepinf	${\bar \pi}$                    (long_name='Quarterly steady state inflation rate')
constebeta 	$\bar \beta$                    (long_name='Time preference rate in percent')
constelab 	${\bar l}$                      (long_name='Steady state hours worked')
ctrend 		${\bar \gamma}$                 (long_name='Net growth rate in percent')
calfa 		${\alpha}$                      (long_name='Share of capital in production')
crhoa 		${\rho_a}$                      (long_name='First-order autocorrelation of productivity shock process') 
crhob 		${\rho_b}$                      (long_name='First-order autocorrelation of risk premium shock process') 
crhog 		${\rho_g}$                      (long_name='First-order autocorrelation of exogenous spending shock process')
crhoqs 		${\rho_i}$                      (long_name='First-order autocorrelation of investment-specific technology shock process')
crhoms 		${\rho_r}$                      (long_name='First-order autocorrelation of monetary policy shock process')
crhopinf 	${\rho_p}$                      (long_name='First-order autocorrelation of price-markup shock process')
crhow  		${\rho_w}$                      (long_name='First-order autocorrelation of wage-markup shock process')
;

% Fixed Parameters
ctou = 0.025;
cg = 0.18;
clandaw = 1.5;
curvp = 10;
curvw = 10;

% Estimated Parameters Initialization

shocks;
var ea;
stderr 0.4618;
var eb;
stderr 1.8513;
var eg;
stderr 0.6090;
var eqs;
stderr 0.6017;
var em;
stderr 0.2397;
var epinf;
stderr 0.1455;
var ew;
stderr 0.2089;
end; 

csadjcost = 6.0144;
csigma = 1.5;
chabb = 0.6361;
cprobw = 0.8087;
csigl = 1.9423;
cprobp = 0.6;
cindw = 0.3243;
cindp = 0.47;
czcap = 0.2696;
cfc = 1.5;
crpi = 1.488;
crr = 0.8762;
cry = 0.0593;
crdy = 0.2347;
constepinf = 0.7;
constebeta = 0.7420;
constelab = 0;
ctrend = 0.3982;
calfa = 0.24;
crhoa = 0.9977;
crhob = 0.5799;
crhog = 0.9957;
crhoqs = 0.7165; 
crhoms = 0;
crhopinf = 0;
crhow = 0;

 


model(linear);
 
% Composite Parameters (deal with parameter dependencies)
#cpie = 1 + constepinf/100;                                                     %Steady state gross inflation rate


#cbeta = 1/(1+constebeta/100);                                                  %Discount factor


#cgamma = 1 + ctrend/100;                                                       %Steady state gross growth rate


#clandap = cfc;                                                                 %Steady state fixed cost share (gross price markup)


#cbetabar = cbeta*cgamma^(-csigma);                                             %Growth-adjusted discount factor in Euler equation


#cr = cpie/(cbeta*cgamma^(-csigma));                                            %Steady state net real interest rate


#crk = (cbeta^(-1))*(cgamma^csigma) - (1-ctou);                                 %r^k_{*}: steady state rental rate


#cw = (calfa^calfa*(1-calfa)^(1-calfa)/(clandap*crk^calfa))^(1/(1-calfa));      %Steady state real wage


#cikbar = (1-(1-ctou)/cgamma);                                                  %1-k_1 in equation LOM capital, equation (8))


#cik = (1-(1-ctou)/cgamma)*cgamma;                                              %i_k: investment to capital ratio


#clk = ((1-calfa)/calfa)*(crk/cw);                                              %Labor to capital ratio


#cky = cfc*(clk)^(calfa-1);                                                     %k_y: steady state output ratio


#ciy = cik*cky;                                                                 %Consumption to investment ratio


#ccy = 1 - cg - cik*cky;                                                        %Consumption to output ratio


#crkky = crk*cky;                                                               %z_y=R_{*}^k*k_y: composite parameter in aggregate resource constraint


#cwhlc = (1/clandaw)*((1-calfa)/calfa)*crk*(cky/ccy);                           %W^{h}_{*}*L_{*}/C_{*} composite parameter in consumption Euler equation (used in c_2 in equation (2))


#conster = (cr-1)*100;                                                          %Steady state federal funds rate ($\bar r$)



% Flexible Price Economy (11 equations)

[name='1. FOC labor with mpl expressed as function of rk and w, flex price economy']
1*a = calfa*rkf + (1-calfa)*(wf);



[name='2. FOC capacity utilization, flex price economy']
zcapf = (1/(czcap/(1-czcap)))*rkf;



[name='3. Firm FOC capital, flex price economy']
rkf = wf + labf - kf;



[name='4. Definition capital services, flex price economy']
kf = kpf(-1) + zcapf;



[name='5. Investment Euler Equation, flex price economy']
invef = (1/(1+cbetabar*cgamma))*invef(-1) + (1/(1+cbetabar*cgamma))*cbetabar*cgamma*invef(+1) + (1/(1+cbetabar*cgamma))*(1/(cgamma^2*csadjcost))*pkf + qs;


[name='6. Arbitrage equation value of capital, flex price economy']
pkf = -rrf + (1/((1-chabb/cgamma)/(csigma*(1+chabb/cgamma))))*b + (crk/(crk+(1-ctou)))*rkf(+1) + ((1-ctou)/(crk+(1-ctou)))*pkf(+1);



[name='7. Consumption Euler Equation, flex price economy'] 
cf = (chabb/cgamma)/(1+chabb/cgamma)*cf(-1) + (1/(1+chabb/cgamma))*cf(+1) + ((csigma-1)*cwhlc/(csigma*(1+chabb/cgamma)))*labf - ((csigma-1)*cwhlc/(csigma*(1+chabb/cgamma)))*labf(+1)  - (1-chabb/cgamma)/(csigma*(1+chabb/cgamma))*rrf + b;



[name='8. Aggregate Resource Constraint, flex price economy']
yf = ccy*cf + ciy*invef + g + crkky*zcapf;



[name='9. Aggregate Production Function, flex price economy']
yf = cfc*calfa*kf + cfc*(1-calfa)*labf + cfc*a;



[name='10. Wage equation, flex price economy']
wf = csigl*labf + (1/(1-chabb/cgamma))*cf - (chabb/cgamma)/(1-chabb/cgamma)*cf(-1);



[name='11. Law of motion for capital, flex price economy']	      
kpf =  (1-cikbar)*kpf(-1) + (cikbar)*invef + (cikbar)*(1+cbetabar*cgamma)*(cgamma^2*csadjcost)*qs;



% Sticky Price - Wage Economy (13 equations)

[name='12. FOC labor with mpl expressed as function of rk and w']
mc =  calfa*rk + (1-calfa)*w - 1*a;



[name='13. FOC capacity utilization']
zcap =  (1/(czcap/(1-czcap)))*rk;



[name='14. Firm FOC capital']
rk = w + lab - k;



[name='15. Definition capital services']
k = kp(-1) + zcap;



[name='16. Investment Euler Equation']
inve = (1/(1+cbetabar*cgamma))*inve(-1) + (1/(1+cbetabar*cgamma))*cbetabar*cgamma*inve(+1) + (1/(1+cbetabar*cgamma))*(1/(cgamma^2*csadjcost))*pk + qs;



[name='17. Arbitrage equation value of capital']
pk = -r + pinf(+1) + (1/((1-chabb/cgamma)/(csigma*(1+chabb/cgamma))))*b + (crk/(crk+(1-ctou)))*rk(+1) + ((1-ctou)/(crk+(1-ctou)))*pk(+1);



[name='18. Consumption Euler Equation']
c = (chabb/cgamma)/(1+chabb/cgamma)*c(-1) + (1/(1+chabb/cgamma))*c(+1) + ((csigma-1)*cwhlc/(csigma*(1+chabb/cgamma)))*lab - ((csigma-1)*cwhlc/(csigma*(1+chabb/cgamma)))*lab(+1) - (1-chabb/cgamma)/(csigma*(1+chabb/cgamma))*r + (1-chabb/cgamma)/(csigma*(1+chabb/cgamma))*pinf(+1) + b;



[name='19. Aggregate Resource Constraint']
y = ccy*c + ciy*inve + g + crkky*zcap;



[name='20. Aggregate Production Function']
y = cfc*calfa*k + cfc*(1-calfa)*lab + cfc*a;



[name='21. New Keynesian Phillips Curve']
pinf = (1/(1+cbetabar*cgamma*cindp))*cbetabar*cgamma*pinf(+1) + (1/(1+cbetabar*cgamma*cindp))*cindp*pinf(-1) + (1/(1+cbetabar*cgamma*cindp))*((1-cprobp)*(1-cbetabar*cgamma*cprobp)/cprobp)/((cfc-1)*curvp+1)*mc + spinf;



[name='22. Wage Phillips Curve']
w*(1 + (1-cprobw)*(1-cbetabar*cgamma*cprobw)/((1+cbetabar*cgamma)*cprobw)*(1/((clandaw-1)*curvw+1))) = (1/(1+cbetabar*cgamma))*w(-1) + (cbetabar*cgamma/(1+cbetabar*cgamma))*w(+1) + (cindw/(1+cbetabar*cgamma))*pinf(-1) - (1+cbetabar*cgamma*cindw)/(1+cbetabar*cgamma)*pinf + (cbetabar*cgamma)/(1+cbetabar*cgamma)*pinf(+1) + (1-cprobw)*(1-cbetabar*cgamma*cprobw)/((1+cbetabar*cgamma)*cprobw)*(1/((clandaw-1)*curvw+1))*csigl*lab + (1-cprobw)*(1-cbetabar*cgamma*cprobw)/((1+cbetabar*cgamma)*cprobw)*(1/((clandaw-1)*curvw+1))*(1/(1-chabb/cgamma))*c - (1-cprobw)*(1-cbetabar*cgamma*cprobw)/((1+cbetabar*cgamma)*cprobw)*(1/((clandaw-1)*curvw+1))*((chabb/cgamma)/(1-chabb/cgamma))*c(-1) + sw;



[name='23. Taylor rule']
r = crpi*(1-crr)*pinf + (cry*(1-crr)+crdy)*y - (cry*(1-crr)+crdy)*yf - crdy*y(-1) + crdy*yf(-1) + crr*r(-1) + ms;



[name='24. Law of motion for capital']  
kp =  (1-cikbar)*kp(-1) + cikbar*inve + cikbar*(1+cbetabar*cgamma)*(cgamma^2)*csadjcost*qs;



%Shock processes (7 equations)
[name='25. Law of motion for productivity shock process']
a = crhoa*a(-1) + ea;



[name='26. Law of motion for risk premium shock process']
b = crhob*b(-1) + eb;



[name='27. Law of motion for exogenous spending shock process']
g = crhog*g(-1) + eg;



[name='28. Law of motion for investment specific technology shock process']
qs = crhoqs*qs(-1) + eqs;



[name='29. Law of motion for monetary policy shock process']
ms = crhoms*ms(-1) + em;



[name='30. Law of motion for price markup shock process']
spinf = crhopinf*spinf(-1) + epinf;


[name='31. Law of motion for wage markup shock process']
sw = crhow*sw(-1) + ew;



% Measurement Equations (7 equations)

[name='32. Measurement equation for output']
dy = y - y(-1) + ctrend;



[name='33. Measurement equation for consumption']
dc = c - c(-1) + ctrend;



[name='34. Measurement equation for investment']
dinve = inve - inve(-1) + ctrend;



[name='35. Measurement equation for real wage']
dw = w - w(-1) + ctrend;



[name='36. Measurement equation for hours worked']
labobs = lab + constelab;



[name='37. Measurement equation for inflation']
pinfobs = 1*(pinf) + constepinf;



[name='38. Measurement equation for federal funds rate'] 
robs =  1*(r) + conster;



end; 


resid;
steady;
check;



estimated_params;
// PARAM NAME, INITVAL, LB, UB, PRIOR_SHAPE, PRIOR_P1, PRIOR_P2, PRIOR_P3, PRIOR_P4, JSCALE
// PRIOR_SHAPE: BETA_PDF, GAMMA_PDF, NORMAL_PDF, INV_GAMMA_PDF
stderr ea, 0.4618, 0.01, 3, INV_GAMMA_PDF, 0.1,2;
stderr eb, 0.1818513, 0.025, 5, INV_GAMMA_PDF, 0.1, 2;
stderr eg, 0.6090, 0.01, 3, INV_GAMMA_PDF, 0.1, 2;
stderr eqs, 0.46017, 0.01, 3, INV_GAMMA_PDF, 0.1, 2;
stderr em, 0.2397, 0.01, 3, INV_GAMMA_PDF, 0.1, 2;
stderr epinf, 0.1455, 0.01, 3, INV_GAMMA_PDF, 0.1, 2;
stderr ew, 0.2089, 0.01, 3, INV_GAMMA_PDF, 0.1, 2;
csadjcost, 6.3325, 2, 15, NORMAL_PDF, 4, 1.5;
csigma, 1.2312, 0.25, 3, NORMAL_PDF, 1.50, 0.375;
chabb, 0.7205, 0.001, 0.99, BETA_PDF, 0.7, 0.1;
cprobw, 0.7937, 0.3, 0.95, BETA_PDF, 0.5, 0.1;
csigl, 2.8401, 0.25, 10, NORMAL_PDF, 2, 0.75;
cprobp, 0.7813, 0.5, 0.95, BETA_PDF, 0.5, 0.10;
cindw, 0.4425, 0.01, 0.99, BETA_PDF, 0.5, 0.15;
cindp, 0.3291, 0.01, 0.99, BETA_PDF, 0.5, 0.15;
czcap, 0.2648, 0.01, 1, BETA_PDF, 0.5, 0.15;
cfc, 1.4672, 1.0, 3, NORMAL_PDF, 1.25, 0.125;
crpi, 1.7985, 1.0, 3, NORMAL_PDF, 1.5, 0.25;
crr, 0.8258, 0.5, 0.975, BETA_PDF, 0.75, 0.10;
cry, 0.0893, 0.001, 0.5, NORMAL_PDF, 0.125, 0.05;
crdy, 0.2239, 0.001, 0.5, NORMAL_PDF, 0.125, 0.05;
constepinf, 0.7, 0.1, 2.0, GAMMA_PDF, 0.625, 0.1;
constebeta, 0.7420, 0.01, 2.0, GAMMA_PDF, 0.25, 0.1;
constelab, 1.2918, -10.0, 10.0, NORMAL_PDF, 0.0, 2.0;
ctrend, 0.3982, 0.1, 0.8, NORMAL_PDF, 0.4, 0.10;
calfa, 0.24, 0.01, 1.0, NORMAL_PDF, 0.3, 0.05;
crhoa, 0.9676 , 0.01, 0.9999, BETA_PDF, 0.5, 0.20;
crhob, 0.2703, 0.01, 0.9999, BETA_PDF, 0.5, 0.20;
crhog, 0.9930, 0.01, 0.9999, BETA_PDF, 0.5, 0.20;
crhoqs, 0.5724, 0.01, 0.9999, BETA_PDF, 0.5, 0.20;
crhoms, 0.3, 0.01, 0.9999, BETA_PDF, 0.5, 0.20;
crhopinf, 0.8692, 0.01, 0.9999,BETA_PDF, 0.5, 0.20;
crhow, 0.9546, 0.001, 0.9999,BETA_PDF, 0.5, 0.20;
end;

varobs dy dc dinve labobs pinfobs dw robs;

%Use this command to get the IRFs of the model
%stoch_simul(irf=10,nocorr,nomoments) y inve pinf lab;

%Use this command to compare the policy and transition functions and the value of the log posterior with my code
%stoch_simul(irf=0,nocorr,nomoments);

%Use this command to get values of the parameters, the MH proposal distribution variance matrix, and the log posterior kernal at the mode of the log posterior kernel
%estimation(datafile=msnk_data_pre_great_moderation,first_obs=3,mh_replic=0,mh_nblocks=1,mode_compute=6);
estimation(datafile=msnk_data_great_moderation,first_obs=3,mh_replic=0,mh_nblocks=1,mode_compute=6);
%estimation(datafile=msnk_data_pre_great_recession,first_obs=3,mh_replic=0,mh_nblocks=1,mode_compute=6);
%estimation(datafile=msnk_data,first_obs=3,mh_replic=0,mh_nblocks=1,mode_compute=6);

%Use this command to estimate the model
%estimation(datafile=msnk_data_pre_great_moderation,first_obs=3,mh_replic=1000000,mh_nblocks=1,mh_drop=0,mode_compute=6);
%estimation(datafile=msnk_data_great_moderation,first_obs=3,mh_replic=1000000,mh_nblocks=1,mh_drop=0,mode_compute=6);
%estimation(datafile=msnk_data_pre_great_recession,first_obs=3,mh_replic=1000000,mh_nblocks=1,mh_drop=0,mode_compute=6);
%generate_trace_plots(1);


 