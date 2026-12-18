load('irf_data.mat');

%Productivity Shock
figure(1)
tiledlayout(3,3,'TileSpacing','compact')
nexttile
line1 = plot(0:20,a_y_al,'--','DisplayName','AL');
hold on
line2 = plot(0:20,a_y_alh,':','DisplayName','ALH');
hold off
title('Output');
xlabel('Periods');
ylabel('% Dev. from SS')
nexttile
plot(0:20,a_c_al,'--','DisplayName','AL');
hold on
plot(0:20,a_c_alh,':','DisplayName','ALH');
hold off
title('Consumption');
xlabel('Periods');
ylabel('% Dev. from SS')
nexttile
plot(0:20,a_inve_al,'--','DisplayName','AL');
hold on
plot(0:20,a_inve_alh,':','DisplayName','ALH');
hold off
title('Investment');
xlabel('Periods');
ylabel('% Dev. from SS')
nexttile
plot(0:20,a_w_al,'--','DisplayName','AL');
hold on
plot(0:20,a_w_alh,':','DisplayName','ALH');
hold off
title('Real Wage');
xlabel('Periods');
ylabel('% Dev. from SS')
nexttile
plot(0:20,a_lab_al,'--','DisplayName','AL');
hold on
plot(0:20,a_lab_alh,':','DisplayName','ALH');
hold off
title('Hours Worked');
xlabel('Periods');
ylabel('% Dev. from SS')
nexttile
plot(0:20,a_pinf_al,'--','DisplayName','AL');
hold on
plot(0:20,a_pinf_alh,':','DisplayName','ALH');
hold off
title('Inflation');
xlabel('Periods');
ylabel('% Dev. from SS')
nexttile
plot(0:20,a_r_al,'--','DisplayName','AL');
hold on
plot(0:20,a_r_alh,':','DisplayName','ALH');
hold off
title('Nominal Interest Rate');
xlabel('Periods');
ylabel('% Dev. from SS')
lg = legend(nexttile(3),[line1,line2]);
lg.Location = 'northeastoutside';






%Risk Premium Shock
figure(2)
tiledlayout(3,3,'TileSpacing','compact')
nexttile
line1 = plot(0:20,b_y_al,'--','DisplayName','AL');
hold on
line2 = plot(0:20,b_y_alh,':','DisplayName','ALH');
hold off
title('Output');
xlabel('Periods');
ylabel('% Dev. from SS')
nexttile
plot(0:20,b_c_al,'--','DisplayName','AL');
hold on
plot(0:20,b_c_alh,':','DisplayName','ALH');
hold off
title('Consumption');
xlabel('Periods');
ylabel('% Dev. from SS')
nexttile
plot(0:20,b_inve_al,'--','DisplayName','AL');
hold on
plot(0:20,b_inve_alh,':','DisplayName','ALH');
hold off
title('Investment');
xlabel('Periods');
ylabel('% Dev. from SS')
nexttile
plot(0:20,b_w_al,'--','DisplayName','AL');
hold on
plot(0:20,b_w_alh,':','DisplayName','ALH');
hold off
title('Real Wage');
xlabel('Periods');
ylabel('% Dev. from SS')
nexttile
plot(0:20,b_lab_al,'--','DisplayName','AL');
hold on
plot(0:20,b_lab_alh,':','DisplayName','ALH');
hold off
title('Hours Worked');
xlabel('Periods');
ylabel('% Dev. from SS')
nexttile
plot(0:20,b_pinf_al,'--','DisplayName','AL');
hold on
plot(0:20,b_pinf_alh,':','DisplayName','ALH');
hold off
title('Inflation');
xlabel('Periods');
ylabel('% Dev. from SS')
nexttile
plot(0:20,b_r_al,'--','DisplayName','AL');
hold on
plot(0:20,b_r_alh,':','DisplayName','ALH');
hold off
title('Nominal Interest Rate');
xlabel('Periods');
ylabel('% Dev. from SS')
lg = legend(nexttile(3),[line1,line2]);
lg.Location = 'northeastoutside';





%Exogenous Spending Shock
figure(3)
tiledlayout(3,3,'TileSpacing','compact')
nexttile
line1 = plot(0:20,g_y_al,'--','DisplayName','AL');
hold on
line2 = plot(0:20,g_y_alh,':','DisplayName','ALH');
hold off
title('Output');
xlabel('Periods');
ylabel('% Dev. from SS')
nexttile
plot(0:20,g_c_al,'--','DisplayName','AL');
hold on
plot(0:20,g_c_alh,':','DisplayName','ALH');
hold off
title('Consumption');
xlabel('Periods');
ylabel('% Dev. from SS')
nexttile
plot(0:20,g_inve_al,'--','DisplayName','AL');
hold on
plot(0:20,g_inve_alh,':','DisplayName','ALH');
hold off
title('Investment');
xlabel('Periods');
ylabel('% Dev. from SS')
nexttile
plot(0:20,g_w_al,'--','DisplayName','AL');
hold on
plot(0:20,g_w_alh,':','DisplayName','ALH');
hold off
title('Real Wage');
xlabel('Periods');
ylabel('% Dev. from SS')
nexttile
plot(0:20,g_lab_al,'--','DisplayName','AL');
hold on
plot(0:20,g_lab_alh,':','DisplayName','ALH');
hold off
title('Hours Worked');
xlabel('Periods');
ylabel('% Dev. from SS')
nexttile
plot(0:20,g_pinf_al,'--','DisplayName','AL');
hold on
plot(0:20,g_pinf_alh,':','DisplayName','ALH');
hold off
title('Inflation');
xlabel('Periods');
ylabel('% Dev. from SS')
nexttile
plot(0:20,g_r_al,'--','DisplayName','AL');
hold on
plot(0:20,g_r_alh,':','DisplayName','ALH');
hold off
title('Nominal Interest Rate');
xlabel('Periods');
ylabel('% Dev. from SS')
lg = legend(nexttile(3),[line1,line2]);
lg.Location = 'northeastoutside';





%Investment Specific Technology Shock
figure(4)
tiledlayout(3,3,'TileSpacing','compact')
nexttile
line1 = plot(0:20,qs_y_al,'--','DisplayName','AL');
hold on
line2 = plot(0:20,qs_y_alh,':','DisplayName','ALH');
hold off
title('Output');
xlabel('Periods');
ylabel('% Dev. from SS')
nexttile
plot(0:20,qs_c_al,'--','DisplayName','AL');
hold on
plot(0:20,qs_c_alh,':','DisplayName','ALH');
hold off
title('Consumption');
xlabel('Periods');
ylabel('% Dev. from SS')
nexttile
plot(0:20,qs_inve_al,'--','DisplayName','AL');
hold on
plot(0:20,qs_inve_alh,':','DisplayName','ALH');
hold off
title('Investment');
xlabel('Periods');
ylabel('% Dev. from SS')
nexttile
plot(0:20,qs_w_al,'--','DisplayName','AL');
hold on
plot(0:20,qs_w_alh,':','DisplayName','ALH');
hold off
title('Real Wage');
xlabel('Periods');
ylabel('% Dev. from SS')
nexttile
plot(0:20,qs_lab_al,'--','DisplayName','AL');
hold on
plot(0:20,qs_lab_alh,':','DisplayName','ALH');
hold off
title('Hours Worked');
xlabel('Periods');
ylabel('% Dev. from SS')
nexttile
plot(0:20,qs_pinf_al,'--','DisplayName','AL');
hold on
plot(0:20,qs_pinf_alh,':','DisplayName','ALH');
hold off
title('Inflation');
xlabel('Periods');
ylabel('% Dev. from SS')
nexttile
plot(0:20,qs_r_al,'--','DisplayName','AL');
hold on
plot(0:20,qs_r_alh,':','DisplayName','ALH');
hold off
title('Nominal Interest Rate');
xlabel('Periods');
ylabel('% Dev. from SS')
lg = legend(nexttile(3),[line1,line2]);
lg.Location = 'northeastoutside';






%Monetary Policy Shock
figure(5)
tiledlayout(3,3,'TileSpacing','compact')
nexttile
line1 = plot(0:20,ms_y_al,'--','DisplayName','AL');
hold on
line2 = plot(0:20,ms_y_alh,':','DisplayName','ALH');
hold off
title('Output');
xlabel('Periods');
ylabel('% Dev. from SS')
nexttile
plot(0:20,ms_c_al,'--','DisplayName','AL');
hold on
plot(0:20,ms_c_alh,':','DisplayName','ALH');
hold off
title('Consumption');
xlabel('Periods');
ylabel('% Dev. from SS')
nexttile
plot(0:20,ms_inve_al,'--','DisplayName','AL');
hold on
plot(0:20,ms_inve_alh,':','DisplayName','ALH');
hold off
title('Investment');
xlabel('Periods');
ylabel('% Dev. from SS')
nexttile
plot(0:20,ms_w_al,'--','DisplayName','AL');
hold on
plot(0:20,ms_w_alh,':','DisplayName','ALH');
hold off
title('Real Wage');
xlabel('Periods');
ylabel('% Dev. from SS')
nexttile
plot(0:20,ms_lab_al,'--','DisplayName','AL');
hold on
plot(0:20,ms_lab_alh,':','DisplayName','ALH');
hold off
title('Hours Worked');
xlabel('Periods');
ylabel('% Dev. from SS')
nexttile
plot(0:20,ms_pinf_al,'--','DisplayName','AL');
hold on
plot(0:20,ms_pinf_alh,':','DisplayName','ALH');
hold off
title('Inflation');
xlabel('Periods');
ylabel('% Dev. from SS')
nexttile
plot(0:20,ms_r_al,'--','DisplayName','AL');
hold on
plot(0:20,ms_r_alh,':','DisplayName','ALH');
hold off
title('Nominal Interest Rate');
xlabel('Periods');
ylabel('% Dev. from SS')
lg = legend(nexttile(3),[line1,line2]);
lg.Location = 'northeastoutside';







%Price Markup Shock
figure(6)
tiledlayout(3,3,'TileSpacing','compact')
nexttile
line1 = plot(0:20,spinf_y_al,'--','DisplayName','AL');
hold on
line2 = plot(0:20,spinf_y_alh,':','DisplayName','ALH');
hold off
title('Output');
xlabel('Periods');
ylabel('% Dev. from SS')
nexttile
plot(0:20,spinf_c_al,'--','DisplayName','AL');
hold on
plot(0:20,spinf_c_alh,':','DisplayName','ALH');
hold off
title('Consumption');
xlabel('Periods');
ylabel('% Dev. from SS')
nexttile
plot(0:20,spinf_inve_al,'--','DisplayName','AL');
hold on
plot(0:20,spinf_inve_alh,':','DisplayName','ALH');
hold off
title('Investment');
xlabel('Periods');
ylabel('% Dev. from SS')
nexttile
plot(0:20,spinf_w_al,'--','DisplayName','AL');
hold on
plot(0:20,spinf_w_alh,':','DisplayName','ALH');
hold off
title('Real Wage');
xlabel('Periods');
ylabel('% Dev. from SS')
nexttile
plot(0:20,spinf_lab_al,'--','DisplayName','AL');
hold on
plot(0:20,spinf_lab_alh,':','DisplayName','ALH');
hold off
title('Hours Worked');
xlabel('Periods');
ylabel('% Dev. from SS')
nexttile
plot(0:20,spinf_pinf_al,'--','DisplayName','AL');
hold on
plot(0:20,spinf_pinf_alh,':','DisplayName','ALH');
hold off
title('Inflation');
xlabel('Periods');
ylabel('% Dev. from SS')
nexttile
plot(0:20,spinf_r_al,'--','DisplayName','AL');
hold on
plot(0:20,spinf_r_alh,':','DisplayName','ALH');
hold off
title('Nominal Interest Rate');
xlabel('Periods');
ylabel('% Dev. from SS')
lg = legend(nexttile(3),[line1,line2]);
lg.Location = 'northeastoutside';





%Wage Markup Shock
figure(7)
tiledlayout(3,3,'TileSpacing','compact')
nexttile
line1 = plot(0:20,sw_y_al,'--','DisplayName','AL');
hold on
line2 = plot(0:20,sw_y_alh,':','DisplayName','ALH');
hold off
title('Output');
xlabel('Periods');
ylabel('% Dev. from SS')
nexttile
plot(0:20,sw_c_al,'--','DisplayName','AL');
hold on
plot(0:20,sw_c_alh,':','DisplayName','ALH');
hold off
title('Consumption');
xlabel('Periods');
ylabel('% Dev. from SS')
nexttile
plot(0:20,sw_inve_al,'--','DisplayName','AL');
hold on
plot(0:20,sw_inve_alh,':','DisplayName','ALH');
hold off
title('Investment');
xlabel('Periods');
ylabel('% Dev. from SS')
nexttile
plot(0:20,sw_w_al,'--','DisplayName','AL');
hold on
plot(0:20,sw_w_alh,':','DisplayName','ALH');
hold off
title('Real Wage');
xlabel('Periods');
ylabel('% Dev. from SS')
nexttile
plot(0:20,sw_lab_al,'--','DisplayName','AL');
hold on
plot(0:20,sw_lab_alh,':','DisplayName','ALH');
hold off
title('Hours Worked');
xlabel('Periods');
ylabel('% Dev. from SS')
nexttile
plot(0:20,sw_pinf_al,'--','DisplayName','AL');
hold on
plot(0:20,sw_pinf_alh,':','DisplayName','ALH');
hold off
title('Inflation');
xlabel('Periods');
ylabel('% Dev. from SS')
nexttile
plot(0:20,sw_r_al,'--','DisplayName','AL');
hold on
plot(0:20,sw_r_alh,':','DisplayName','ALH');
hold off
title('Nominal Interest Rate');
xlabel('Periods');
ylabel('% Dev. from SS')
lg = legend(nexttile(3),[line1,line2]);
lg.Location = 'northeastoutside';