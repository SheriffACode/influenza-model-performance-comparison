function plot_data2(outDir)
% Combined from plot_data.m and plot_data2.m, Fall 2024.
% The 14 rows are from the final report's boarding school data table.
if nargin < 1, outDir = fullfile(pwd,'results'); end
if ~exist(outDir,'dir'), mkdir(outDir); end
Day = (1:14)';
Infected = [3 8 28 75 221 293 266 237 186 125 69 28 10 5]';
Recovery = [0 0 0 0 9 24 66 126 168 221 239 220 176 123]';
data = table(Day,Infected,Recovery);
writetable(data,fullfile(outDir,'observations.csv'));

days = data.Day;
infected = data.Infected;
recovery = data.Recovery;

% Plot infected cases
figure;
plot(days, infected, '-o', 'DisplayName', 'Infected');
hold on;

% Plot recovery cases
plot(days, recovery, '-x', 'DisplayName', 'Recovery');
hold off;

% Add labels and title
xlabel('Days');
ylabel('Number of People');
title('Influenza Outbreak in England (1978)');
legend show;
grid on;
print(gcf,fullfile(outDir,'data_plot.png'),'-dpng','-r180');

days = data.Day;
infected = data.Infected;


% Define the corresponding dates
dates = datetime(1978,1,22) + days - 1;


% Create the plot
figure;
plot(dates, infected, 'o', 'MarkerFaceColor', 'b'); % Only plot the points without connecting them
xlabel('Date');
ylabel('Number of students in bed');
title('Number of Students in Bed during Influenza A (H1N1) Outbreak (Jan 22 - Feb 4, 1978)');
grid on;


% Adjust the axes and date ticks
xlim([dates(1) dates(end)]);
ylim([0 max(infected) + 50]);


% Rotate the date labels for better readability

xtickformat('dd-MMM');


print(gcf,fullfile(outDir,'data_plot1.png'),'-dpng','-r180');
end
