% Load the data
data = readtable(fullfile(fileparts(mfilename('fullpath')),'..','..','data','workbook.csv'));

% Extract columns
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
datetick('x', 'dd-mmm', 'keepticks');
xtickformat('dd-MMM');
