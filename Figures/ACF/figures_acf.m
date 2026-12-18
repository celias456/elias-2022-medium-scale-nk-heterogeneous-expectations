load('acf_data.mat');

tiledlayout(3,3,'TileSpacing','compact')
nexttile
line1 = plot(1:10,dy_data,'DisplayName','Data');
hold on
line2 = plot(1:10,dy_al,'--','DisplayName','AL');
line3 = plot(1:10,dy_alh,':','DisplayName','ALH');
hold off
title('Output Growth');
xlabel('Lag');
ylabel('Autocorrelation');
xlim([1 10])
xticks([1 5 10])
nexttile
plot(1:10,dc_data,'DisplayName','Data');
hold on
plot(1:10,dc_al,'--','DisplayName','AL');
plot(1:10,dc_alh,':','DisplayName','ALH');
hold off
title('Consumption Growth');
xlabel('Lag');
ylabel('Autocorrelation');
xlim([1 10])
xticks([1 5 10])
nexttile
plot(1:10,dinve_data,'DisplayName','Data');
hold on
plot(1:10,dinve_al,'--','DisplayName','AL');
plot(1:10,dinve_alh,':','DisplayName','ALH');
hold off
title('Investment Growth');
xlabel('Lag');
ylabel('Autocorrelation');
xlim([1 10])
xticks([1 5 10])
nexttile
plot(1:10,dw_data,'DisplayName','Data');
hold on
plot(1:10,dw_al,'--','DisplayName','AL');
plot(1:10,dw_alh,':','DisplayName','ALH');
hold off
title('Real Wage Growth');
xlabel('Lag');
ylabel('Autocorrelation');
xlim([1 10])
xticks([1 5 10])
nexttile
plot(1:10,labobs_data,'DisplayName','Data');
hold on
plot(1:10,labobs_al,'--','DisplayName','AL');
plot(1:10,labobs_alh,':','DisplayName','ALH');
hold off
title('Log Hours Worked');
xlabel('Lag');
ylabel('Autocorrelation');
xlim([1 10])
xticks([1 5 10])
nexttile
plot(1:10,pinfobs_data,'DisplayName','Data');
hold on
plot(1:10,pinfobs_al,'--','DisplayName','AL');
plot(1:10,pinfobs_alh,':','DisplayName','ALH');
hold off
title('Inflation Rate');
xlabel('Lag');
ylabel('Autocorrelation');
xlim([1 10])
xticks([1 5 10])
nexttile
plot(1:10,robs_data,'DisplayName','Data');
hold on
plot(1:10,robs_al,'--','DisplayName','AL');
plot(1:10,robs_alh,':','DisplayName','ALH');
hold off
title('Nominal Interest Rate');
xlabel('Lag');
ylabel('Autocorrelation');
xlim([1 10])
xticks([1 5 10])
% Create a Legend with the data from multiple axes
lg = legend(nexttile(3),[line1,line2,line3]);
lg.Location = 'northeastoutside';
