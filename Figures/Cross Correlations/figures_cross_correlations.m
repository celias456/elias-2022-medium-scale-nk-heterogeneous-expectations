load('cross_correlations_data.mat');

%Output Growth
figure(1)
tiledlayout(2,3,'TileSpacing','compact')
nexttile
line1 = plot(-5:5,dy_dc_data,'DisplayName','Data');
hold on
line2 = plot(-5:5,dy_dc_al,'--','DisplayName','AL');
line3 = plot(-5:5,dy_dc_alh,':','DisplayName','ALH');
hold off
title('Consumption Growth');
xlabel('Lag and Lead');
ylabel('Correlation');
nexttile
plot(-5:5,dy_dinve_data,'DisplayName','Data');
hold on
plot(-5:5,dy_dinve_al,'--','DisplayName','AL');
plot(-5:5,dy_dinve_alh,':','DisplayName','ALH');
hold off
title('Investment Growth');
xlabel('Lag and Lead');
ylabel('Correlation');
nexttile
plot(-5:5,dy_dw_data,'DisplayName','Data');
hold on
plot(-5:5,dy_dw_al,'--','DisplayName','AL');
plot(-5:5,dy_dw_alh,':','DisplayName','ALH');
hold off
title('Real Wage Growth');
xlabel('Lag and Lead');
ylabel('Correlation');
nexttile
plot(-5:5,dy_labobs_data,'DisplayName','Data');
hold on
plot(-5:5,dy_labobs_al,'--','DisplayName','AL');
plot(-5:5,dy_labobs_alh,':','DisplayName','ALH');
hold off
title('Log Hours Worked');
xlabel('Lag and Lead');
ylabel('Correlation');
nexttile
plot(-5:5,dy_pinfobs_data,'DisplayName','Data');
hold on
plot(-5:5,dy_pinfobs_al,'--','DisplayName','AL');
plot(-5:5,dy_pinfobs_alh,':','DisplayName','ALH');
hold off
title('Inflation Rate');
xlabel('Lag and Lead');
ylabel('Correlation');
nexttile
plot(-5:5,dy_robs_data,'DisplayName','Data');
hold on
plot(-5:5,dy_robs_al,'--','DisplayName','AL');
plot(-5:5,dy_robs_alh,':','DisplayName','ALH');
hold off
title('Nominal Interest Rate');
xlabel('Lag and Lead');
ylabel('Correlation');
lg = legend(nexttile(3),[line1,line2,line3]);
lg.Location = 'northeastoutside';





%Consumption Growth
figure(2)
tiledlayout(2,3,'TileSpacing','compact')
nexttile
line1 = plot(-5:5,dc_dy_data,'DisplayName','Data');
hold on
line2 = plot(-5:5,dc_dy_al,'--','DisplayName','AL');
line3 = plot(-5:5,dc_dy_alh,':','DisplayName','ALH');
hold off
title('Output Growth');
xlabel('Lag and Lead');
ylabel('Correlation');
nexttile
plot(-5:5,dc_dinve_data,'DisplayName','Data');
hold on
plot(-5:5,dc_dinve_al,'--','DisplayName','AL');
plot(-5:5,dc_dinve_alh,':','DisplayName','ALH');
hold off
title('Investment Growth');
xlabel('Lag and Lead');
ylabel('Correlation');
nexttile
plot(-5:5,dc_dw_data,'DisplayName','Data');
hold on
plot(-5:5,dc_dw_al,'--','DisplayName','AL');
plot(-5:5,dc_dw_alh,':','DisplayName','ALH');
hold off
title('Real Wage Growth');
xlabel('Lag and Lead');
ylabel('Correlation');
nexttile
plot(-5:5,dc_labobs_data,'DisplayName','Data');
hold on
plot(-5:5,dc_labobs_al,'--','DisplayName','AL');
plot(-5:5,dc_labobs_alh,':','DisplayName','ALH');
hold off
title('Log Hours Worked');
xlabel('Lag and Lead');
ylabel('Correlation');
nexttile
plot(-5:5,dc_pinfobs_data,'DisplayName','Data');
hold on
plot(-5:5,dc_pinfobs_al,'--','DisplayName','AL');
plot(-5:5,dc_pinfobs_alh,':','DisplayName','ALH');
hold off
title('Inflation Rate');
xlabel('Lag and Lead');
ylabel('Correlation');
nexttile
plot(-5:5,dc_robs_data,'DisplayName','Data');
hold on
plot(-5:5,dc_robs_al,'--','DisplayName','AL');
plot(-5:5,dc_robs_alh,':','DisplayName','ALH');
hold off
title('Nominal Interest Rate');
xlabel('Lag and Lead');
ylabel('Correlation');
lg = legend(nexttile(3),[line1,line2,line3]);
lg.Location = 'northeastoutside';





%Investment Growth
figure(3)
tiledlayout(2,3,'TileSpacing','compact')
nexttile
line1 = plot(-5:5,dinve_dy_data,'DisplayName','Data');
hold on
line2 = plot(-5:5,dinve_dy_al,'--','DisplayName','AL');
line3 = plot(-5:5,dinve_dy_alh,':','DisplayName','ALH');
hold off
title('Output Growth');
xlabel('Lag and Lead');
ylabel('Correlation');
nexttile
plot(-5:5,dinve_dc_data,'DisplayName','Data');
hold on
plot(-5:5,dinve_dc_al,'--','DisplayName','AL');
plot(-5:5,dinve_dc_alh,':','DisplayName','ALH');
hold off
title('Consumption Growth');
xlabel('Lag and Lead');
ylabel('Correlation');
nexttile
plot(-5:5,dinve_dw_data,'DisplayName','Data');
hold on
plot(-5:5,dinve_dw_al,'--','DisplayName','AL');
plot(-5:5,dinve_dw_alh,':','DisplayName','ALH');
hold off
title('Real Wage Growth');
xlabel('Lag and Lead');
ylabel('Correlation');
nexttile
plot(-5:5,dinve_labobs_data,'DisplayName','Data');
hold on
plot(-5:5,dinve_labobs_al,'--','DisplayName','AL');
plot(-5:5,dinve_labobs_alh,':','DisplayName','ALH');
hold off
title('Log Hours Worked');
xlabel('Lag and Lead');
ylabel('Correlation');
nexttile
plot(-5:5,dinve_pinfobs_data,'DisplayName','Data');
hold on
plot(-5:5,dinve_pinfobs_al,'--','DisplayName','AL');
plot(-5:5,dinve_pinfobs_alh,':','DisplayName','ALH');
hold off
title('Inflation Rate');
xlabel('Lag and Lead');
ylabel('Correlation');
nexttile
plot(-5:5,dinve_robs_data,'DisplayName','Data');
hold on
plot(-5:5,dinve_robs_al,'--','DisplayName','AL');
plot(-5:5,dinve_robs_alh,':','DisplayName','ALH');
hold off
title('Nominal Interest Rate');
xlabel('Lag and Lead');
ylabel('Correlation');
lg = legend(nexttile(3),[line1,line2,line3]);
lg.Location = 'northeastoutside';





%Wage Growth
figure(4)
tiledlayout(2,3,'TileSpacing','compact')
nexttile
line1 = plot(-5:5,dw_dy_data,'DisplayName','Data');
hold on
line2 = plot(-5:5,dw_dy_al,'--','DisplayName','AL');
line3 = plot(-5:5,dw_dy_alh,':','DisplayName','ALH');
hold off
title('Output Growth');
xlabel('Lag and Lead');
ylabel('Correlation');
nexttile
plot(-5:5,dw_dc_data,'DisplayName','Data');
hold on
plot(-5:5,dw_dc_al,'--','DisplayName','AL');
plot(-5:5,dw_dc_alh,':','DisplayName','ALH');
hold off
title('Consumption Growth');
xlabel('Lag and Lead');
ylabel('Correlation');
nexttile
plot(-5:5,dw_dinve_data,'DisplayName','Data');
hold on
plot(-5:5,dw_dinve_al,'--','DisplayName','AL');
plot(-5:5,dw_dinve_alh,':','DisplayName','ALH');
hold off
title('Investment Growth');
xlabel('Lag and Lead');
ylabel('Correlation');
nexttile
plot(-5:5,dw_labobs_data,'DisplayName','Data');
hold on
plot(-5:5,dw_labobs_al,'--','DisplayName','AL');
plot(-5:5,dw_labobs_alh,':','DisplayName','ALH');
hold off
title('Log Hours Worked');
xlabel('Lag and Lead');
ylabel('Correlation');
nexttile
plot(-5:5,dw_pinfobs_data,'DisplayName','Data');
hold on
plot(-5:5,dw_pinfobs_al,'--','DisplayName','AL');
plot(-5:5,dw_pinfobs_alh,':','DisplayName','ALH');
hold off
title('Inflation Rate');
xlabel('Lag and Lead');
ylabel('Correlation');
nexttile
plot(-5:5,dw_robs_data,'DisplayName','Data');
hold on
plot(-5:5,dw_robs_al,'--','DisplayName','AL');
plot(-5:5,dw_robs_alh,':','DisplayName','ALH');
hold off
title('Nominal Interest Rate');
xlabel('Lag and Lead');
ylabel('Correlation');
lg = legend(nexttile(3),[line1,line2,line3]);
lg.Location = 'northeastoutside';





%Hours Worked
figure(5)
tiledlayout(2,3,'TileSpacing','compact')
nexttile
line1 = plot(-5:5,labobs_dy_data,'DisplayName','Data');
hold on
line2 = plot(-5:5,labobs_dy_al,'--','DisplayName','AL');
line3 = plot(-5:5,labobs_dy_alh,':','DisplayName','ALH');
hold off
title('Output Growth');
xlabel('Lag and Lead');
ylabel('Correlation');
nexttile
plot(-5:5,labobs_dc_data,'DisplayName','Data');
hold on
plot(-5:5,labobs_dc_al,'--','DisplayName','AL');
plot(-5:5,labobs_dc_alh,':','DisplayName','ALH');
hold off
title('Consumption Growth');
xlabel('Lag and Lead');
ylabel('Correlation');
nexttile
plot(-5:5,labobs_dinve_data,'DisplayName','Data');
hold on
plot(-5:5,labobs_dinve_al,'--','DisplayName','AL');
plot(-5:5,labobs_dinve_alh,':','DisplayName','ALH');
hold off
title('Investment Growth');
xlabel('Lag and Lead');
ylabel('Correlation');
nexttile
plot(-5:5,labobs_dw_data,'DisplayName','Data');
hold on
plot(-5:5,labobs_dw_al,'--','DisplayName','AL');
plot(-5:5,labobs_dw_alh,':','DisplayName','ALH');
hold off
title('Real Wage Growth');
xlabel('Lag and Lead');
ylabel('Correlation');
nexttile
plot(-5:5,labobs_pinfobs_data,'DisplayName','Data');
hold on
plot(-5:5,labobs_pinfobs_al,'--','DisplayName','AL');
plot(-5:5,labobs_pinfobs_alh,':','DisplayName','ALH');
hold off
title('Inflation Rate');
xlabel('Lag and Lead');
ylabel('Correlation');
nexttile
plot(-5:5,labobs_robs_data,'DisplayName','Data');
hold on
plot(-5:5,labobs_robs_al,'--','DisplayName','AL');
plot(-5:5,labobs_robs_alh,':','DisplayName','ALH');
hold off
title('Nominal Interest Rate');
xlabel('Lag and Lead');
ylabel('Correlation');
lg = legend(nexttile(3),[line1,line2,line3]);
lg.Location = 'northeastoutside';





%Inflation
figure(6)
tiledlayout(2,3,'TileSpacing','compact')
nexttile
line1 = plot(-5:5,pinfobs_dy_data,'DisplayName','Data');
hold on
line2 = plot(-5:5,pinfobs_dy_al,'--','DisplayName','AL');
line3 = plot(-5:5,pinfobs_dy_alh,':','DisplayName','ALH');
hold off
title('Output Growth');
xlabel('Lag and Lead');
ylabel('Correlation');
nexttile
plot(-5:5,pinfobs_dc_data,'DisplayName','Data');
hold on
plot(-5:5,pinfobs_dc_al,'--','DisplayName','AL');
plot(-5:5,pinfobs_dc_alh,':','DisplayName','ALH');
hold off
title('Consumption Growth');
xlabel('Lag and Lead');
ylabel('Correlation');
nexttile
plot(-5:5,pinfobs_dinve_data,'DisplayName','Data');
hold on
plot(-5:5,pinfobs_dinve_al,'--','DisplayName','AL');
plot(-5:5,pinfobs_dinve_alh,':','DisplayName','ALH');
hold off
title('Investment Growth');
xlabel('Lag and Lead');
ylabel('Correlation');
nexttile
plot(-5:5,pinfobs_dw_data,'DisplayName','Data');
hold on
plot(-5:5,pinfobs_dw_al,'--','DisplayName','AL');
plot(-5:5,pinfobs_dw_alh,':','DisplayName','ALH');
hold off
title('Real Wage Growth');
xlabel('Lag and Lead');
ylabel('Correlation');
nexttile
plot(-5:5,pinfobs_labobs_data,'DisplayName','Data');
hold on
plot(-5:5,pinfobs_labobs_al,'--','DisplayName','AL');
plot(-5:5,pinfobs_labobs_alh,':','DisplayName','ALH');
hold off
title('Log Hours Worked');
xlabel('Lag and Lead');
ylabel('Correlation');
nexttile
plot(-5:5,pinfobs_robs_data,'DisplayName','Data');
hold on
plot(-5:5,pinfobs_robs_al,'--','DisplayName','AL');
plot(-5:5,pinfobs_robs_alh,':','DisplayName','ALH');
hold off
title('Nominal Interest Rate');
xlabel('Lag and Lead');
ylabel('Correlation');
lg = legend(nexttile(3),[line1,line2,line3]);
lg.Location = 'northeastoutside';






%Nominal Interest Rate
figure(7)
tiledlayout(2,3,'TileSpacing','compact')
nexttile
line1 = plot(-5:5,robs_dy_data,'DisplayName','Data');
hold on
line2 = plot(-5:5,robs_dy_al,'--','DisplayName','AL');
line3 = plot(-5:5,robs_dy_alh,':','DisplayName','ALH');
hold off
title('Output Growth');
xlabel('Lag and Lead');
ylabel('Correlation');
nexttile
plot(-5:5,robs_dc_data,'DisplayName','Data');
hold on
plot(-5:5,robs_dc_al,'--','DisplayName','AL');
plot(-5:5,robs_dc_alh,':','DisplayName','ALH');
hold off
title('Consumption Growth');
xlabel('Lag and Lead');
ylabel('Correlation');
nexttile
plot(-5:5,robs_dinve_data,'DisplayName','Data');
hold on
plot(-5:5,robs_dinve_al,'--','DisplayName','AL');
plot(-5:5,robs_dinve_alh,':','DisplayName','ALH');
hold off
title('Investment Growth');
xlabel('Lag and Lead');
ylabel('Correlation');
nexttile
plot(-5:5,robs_dw_data,'DisplayName','Data');
hold on
plot(-5:5,robs_dw_al,'--','DisplayName','AL');
plot(-5:5,robs_dw_alh,':','DisplayName','ALH');
hold off
title('Real Wage Growth');
xlabel('Lag and Lead');
ylabel('Correlation');
nexttile
plot(-5:5,robs_labobs_data,'DisplayName','Data');
hold on
plot(-5:5,robs_labobs_al,'--','DisplayName','AL');
plot(-5:5,robs_labobs_alh,':','DisplayName','ALH');
hold off
title('Log Hours Worked');
xlabel('Lag and Lead');
ylabel('Correlation');
nexttile
plot(-5:5,robs_pinfobs_data,'DisplayName','Data');
hold on
plot(-5:5,robs_pinfobs_al,'--','DisplayName','AL');
plot(-5:5,robs_pinfobs_alh,':','DisplayName','ALH');
hold off
title('Inflation Rate');
xlabel('Lag and Lead');
ylabel('Correlation');
lg = legend(nexttile(3),[line1,line2,line3]);
lg.Location = 'northeastoutside';