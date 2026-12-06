function run_assignments(whichCase, outDir)
% Fall 2024 mathematical epidemiology. Cases 1 to 4 are assignment 1, cases 5 to 10 are assignment 2.
% The two source folders used overlapping function names. Each case now resolves its own equations.
% The SEMIR recovery flow uses a positive sign and the second removal rate for the final stage.
% Deaths in the original seven-variable plots are a subset of total removals.
% Run run_assignments for the complete set or pass a case number.
% Each case uses its own local variables. Existing figures are left open.
if nargin < 2, outDir = fullfile(pwd, 'results', 'run_assignments'); end
if ~exist(outDir, 'dir'), mkdir(outDir); end
jobs = {@A1_plotsir, @A1_plotseir, @A1_plotsemir, @A1_new_seir, @A2_plotseir, @A2_plotsemir, @A2_Analysis_plot2, @A2_plotseihr, @A2_plotseihr_alpha, @A2_plotseihr_gammaH};
names = {'A1_plotsir', 'A1_plotseir', 'A1_plotsemir', 'A1_new_seir', 'A2_plotseir', 'A2_plotsemir', 'A2_Analysis_plot2', 'A2_plotseihr', 'A2_plotseihr_alpha', 'A2_plotseihr_gammaH'};
if nargin < 1, whichCase = 1:numel(jobs); end
for i = whichCase(:)'
    fprintf('Running %s\n', names{i});
    before = findall(groot,'Type','figure');
    jobs{i}();
    drawnow
    figs = setdiff(findall(groot,'Type','figure'), before);
    for j = 1:numel(figs)
        filename = sprintf('%s_%02d.png', names{i}, j);
        print(figs(j), fullfile(outDir, filename), '-dpng', '-r160');
    end
end
end

% Source: A1_plotsir.m
function A1_plotsir()
% Parameter values
gamma = 1/3; % Removal rate (1/gamma is the average infectious period)
fat = 0; % Proportion of infectious individuals that die from the disease
N = 10000; % Population size
R0 = 3; % The basic reproduction number R0 = beta/gamma

beta = R0 * gamma; % Transmission rate
I0 = 1; % Initial number of infectious individuals at time t=0

% Initial conditions: S, I, R, cumulative infections
IC = zeros(1, 4);
IC(1) = N -I0; % S - Susceptible individuals
IC(2) = I0; % I - Infectious individuals
IC(3) = 0; % R - Recovered individuals
IC(4) = I0; % C - Cumulative infections

% Time span
tf = 0:1:100;

% Solve the ODE system
[t, x] = ode45(@A1_sir_rhs, tf, IC, [], beta, gamma, fat);

% Plot the model solutions
figure;

subplot(3, 2, 1);
plot(t, x(:, 1), 'b', 'LineWidth', 2);
ylabel('S(t) - Susceptible');
set(gca, 'FontSize', 16);
grid on;

subplot(3, 2, 2);
plot(t, x(:, 2), 'r', 'LineWidth', 2);
ylabel('I(t) - Infected');
set(gca, 'FontSize', 16);
grid on;

subplot(3, 2, 3);
plot(t, x(:, 3), 'g', 'LineWidth', 2);
ylabel('R(t) - Recovered');
set(gca, 'FontSize', 16);
grid on;

subplot(3, 2, 4);
plot(t, x(:, 4), 'm', 'LineWidth', 2);
ylabel('Cumulative Infections');
xlabel('Time (days)');
set(gca, 'FontSize', 16);
grid on;

set(gcf, 'Color', 'white');
end

% Source: A1_plotseir.m
function A1_plotseir()
% Parameter values
gamma = 1/3; % Removal rate (1/gamma is the average infectious period)
fat = 0; % Proportion of infectious individuals that die from the disease
N = 10000; % Population size
R0 = 3; % The basic reproduction number R0 = beta/gamma

beta = R0 * gamma; % Transmission rate
k = 1/2;
I0 = 1; % Initial number of infectious individuals at time t=0
E0 = 1; 
% Initial conditions: S, I, R, cumulative infections
IC = zeros(1, 5);
IC(1) = N -E0-I0; % S - Susceptible individuals
IC(2) = E0; % E- Exposed individuals
IC(3) = I0; % I - Infectious individuals
IC(4) = 0; % R - Recovered individuals
IC(5) = I0; % C - Cumulative infections

% Time span
tf = 0:1:100;

% Solve the ODE system
[t, x] = ode45(@A1_seir_rhs, tf, IC, [], beta, k, gamma, fat);

% Plot the model solutions
figure;

subplot(3, 2, 1);
plot(t, x(:, 1), 'b', 'LineWidth', 2);
ylabel('S(t) - Susceptible');
set(gca, 'FontSize', 16);
grid on;

subplot(3, 2, 2);
plot(t, x(:, 2), 'c', 'LineWidth', 2);
ylabel('Exposed');
xlabel('Time (days)');
set(gca, 'FontSize', 16);
grid on;

subplot(3, 2, 3);
plot(t, x(:, 3), 'r', 'LineWidth', 2);
ylabel('I(t) - Infected');
set(gca, 'FontSize', 16);
grid on;

subplot(3, 2, 4);
plot(t, x(:, 4), 'g', 'LineWidth', 2);
ylabel('R(t) - Recovered');
set(gca, 'FontSize', 16);
grid on;

subplot(3, 2, 5);
plot(t, x(:, 5), 'm', 'LineWidth', 2);
ylabel('Cumulative Infections');
xlabel('Time (days)');
set(gca, 'FontSize', 16);
grid on;

set(gcf, 'Color', 'white');
end

% Source: A1_plotsemir.m
function A1_plotsemir()
% Parameter values
gamma1 = 1/2; % Removal rate (1/gamma is the average infectious period)
fat = 0.08; % Proportion of infectious individuals that die from the disease
N = 100000; % Population size
R0 = 2.1; % The basic reproduction number R0 = beta/gamma
gamma2 = 1/3;
beta1 = 0.3; % Transmission rate
beta2 = 0.5;
k = 1/2;
I0 = 1; % Initial number of infectious individuals at time t=0
M0 = 1; 
% Initial conditions: S, I, R, cumulative infections
IC = zeros(1, 6);
IC(1) = N-M0-I0; % S - Susceptible individuals
IC(2) = 0; % E- Exposed individuals
IC(3) = M0;
IC(4) = I0; % I - Infectious individuals
IC(5) = 0; % R - Recovered individuals
IC(6) = I0; % C - Cumulative infections

% Time span
tf = 0:1:200;

% Solve the ODE system
[t, x] = ode45(@A1_semir_rhs, tf, IC, [], beta1, beta2, k, gamma1, gamma2, fat);

% Plot the model solutions
figure;

subplot(3, 2, 1);
plot(t, x(:, 1), 'b', 'LineWidth', 2);
ylabel('S(t) - Susceptible');
set(gca, 'FontSize', 16);
grid on;

subplot(3, 2, 2);
plot(t, x(:, 2), 'c', 'LineWidth', 2);
ylabel('Exposed');
xlabel('Time (days)');
set(gca, 'FontSize', 16);
grid on;

subplot(3, 2, 3);
plot(t, x(:, 3), 'c', 'LineWidth', 2);
ylabel('Mildly Symptomatic');
xlabel('Time (days)');
set(gca, 'FontSize', 16);
grid on;

subplot(3, 2, 4);
plot(t, x(:, 4), 'r', 'LineWidth', 2);
ylabel('I(t) - Infected');
set(gca, 'FontSize', 16);
grid on;

subplot(3, 2, 5);
plot(t, x(:, 5), 'g', 'LineWidth', 2);
ylabel('R(t) - Recovered');
set(gca, 'FontSize', 16);
grid on;

subplot(3, 2, 6);
plot(t, x(:, 6), 'm', 'LineWidth', 2);
ylabel('Cumulative Infections');
xlabel('Time (days)');
set(gca, 'FontSize', 16);
grid on;

set(gcf, 'Color', 'white');
end

% Source: A1_new_seir.m
function A1_new_seir()
% Parameter values
gamma = 1/3;  % Removal rate (1/gamma is the average infectious period)
fat = 0;      % Proportion of infectious individuals that die from the disease
N = 10000;    % Population size
R0 = 3;       % The basic reproduction number R0 = beta/gamma
beta = R0 * gamma;  % Transmission rate

I0 = 1;  % Initial number of infectious individuals at time t=0
E0 = 1;  % Initial number of exposed individuals

% Initial conditions: S, E, I, R, Cumulative infections
IC = zeros(1, 5);
IC(1) = N - E0 - I0;  % S - Susceptible individuals
IC(2) = E0;           % E - Exposed individuals
IC(3) = I0;           % I - Infectious individuals
IC(4) = 0;            % R - Recovered individuals
IC(5) = I0;           % C - Cumulative infections

% Time span
tf = 0:1:100;

% Values of k to vary
k_values = [1/5, 1/3, 1/2, 1, 2];  % Different rates of exposed to infectious

% Plotting the results for each value of k
figure;
for i = 1:length(k_values)
    k = k_values(i);
    
    % Solve the ODE system
    [t, x] = ode45(@A1_new_seir_rhs, tf, IC, [], beta, k, gamma, fat);
    
    % Plot the model solutions
    subplot(3, 2, 1);
    plot(t, x(:, 1), 'LineWidth', 2, 'DisplayName', ['k = ', num2str(k)]);
    hold on;
    ylabel('S(t) - Susceptible');
    set(gca, 'FontSize', 16);
    grid on;
    
    subplot(3, 2, 2);
    plot(t, x(:, 2), 'LineWidth', 2, 'DisplayName', ['k = ', num2str(k)]);
    hold on;
    ylabel('Exposed');
    xlabel('Time (days)');
    set(gca, 'FontSize', 16);
    grid on;
    
    subplot(3, 2, 3);
    plot(t, x(:, 3), 'LineWidth', 2, 'DisplayName', ['k = ', num2str(k)]);
    hold on;
    ylabel('I(t) - Infected');
    set(gca, 'FontSize', 16);
    grid on;
    
    subplot(3, 2, 4);
    plot(t, x(:, 4), 'LineWidth', 2, 'DisplayName', ['k = ', num2str(k)]);
    hold on;
    ylabel('R(t) - Recovered');
    set(gca, 'FontSize', 16);
    grid on;
    
    subplot(3, 2, 5);
    plot(t, x(:, 5), 'LineWidth', 2, 'DisplayName', ['k = ', num2str(k)]);
    hold on;
    ylabel('Cumulative Infections');
    xlabel('Time (days)');
    set(gca, 'FontSize', 16);
    grid on;
end

% Add legends to each subplot
subplot(3, 2, 1); legend show;
subplot(3, 2, 2); legend show;
subplot(3, 2, 3); legend show;
subplot(3, 2, 4); legend show;
subplot(3, 2, 5); legend show;

set(gcf, 'Color', 'white');

% SEIR function definition
end

% Source: A2_plotseir.m
function A2_plotseir()
% Parameter values
k = 1/2; % Rate of progression from exposed to infectious
gamma1 = 1/2; % Removal rate (1/gamma is the average infectious period)
gamma2 = 1/3;
fat = 0.08; % Proportion of infectious individuals that die from the disease
N = 100000; % Population size

R0 = 2.27; % Basic reproduction number, R0 = beta/gamma
beta1 = 0.3; % Transmission rate
beta2 = 0.5;

I0 = 1; % Initial number of infectious individuals at time t=0
M0 = 1;

% Initial conditions: [S, E, I, R, D, Cumulative infections]
IC = zeros(1, 7);
IC(1) = N - M0 - I0; % Susceptible individuals
IC(2) = 0; % Exposed individuals
IC(3) = M0;
IC(4) = I0; % Infectious individuals
IC(5) = 0; % Recovered individuals
IC(6) = 0; % Deceased individuals
IC(7) = I0; % Cumulative infections

% Time span for the simulation
tf = 0:1:200;

% Solve the ODE system using ode45
[t, x] = ode45(@A2_seir_rhs, tf, IC, [], beta1, beta2, k, gamma1, gamma2, fat);

% Plot the model solutions
figure;

subplot(3, 2, 1);
plot(t, x(:, 1), 'b', 'LineWidth', 2);
ylabel('S(t) - Susceptible');
set(gca, 'FontSize', 16);
grid on;

subplot(3, 2, 2);
plot(t, x(:, 2), 'm', 'LineWidth', 2);
ylabel('E(t) - Exposed');
set(gca, 'FontSize', 16);
grid on;

subplot(3, 2, 3);
plot(t, x(:, 3), 'm', 'LineWidth', 2);
ylabel('M(t) - Mildly Symptomatics');
set(gca, 'FontSize', 16);
grid on;

subplot(3, 2, 4);
plot(t, x(:, 4), 'r', 'LineWidth', 2);
ylabel('I(t) - Infected');
set(gca, 'FontSize', 16);
grid on;

subplot(3, 2, 5);
plot(t, x(:, 5), 'g', 'LineWidth', 2);
ylabel('R(t) - Recovered');
set(gca, 'FontSize', 16);
grid on;

subplot(3, 2, 6);
plot(t, x(:, 6), 'k', 'LineWidth', 2);
ylabel('D(t) - Deceased');
xlabel('Time (days)');
set(gca, 'FontSize', 16);
grid on;

subplot(3, 2, 7);
plot(t, x(:, 7), 'm', 'LineWidth', 2);
ylabel('Cumulative Infections');
xlabel('Time (days)');
set(gca, 'FontSize', 16);
grid on;

set(gcf, 'Color', 'white');
end

% Source: A2_plotsemir.m
function A2_plotsemir()
% Parameter values
k = 1/2; % Rate of progression from exposed to infectious
gamma_M = 1/2; % Removal rate (1/gamma is the average infectious period)
gamma_I = 1/3;
fat = 0.08; % Proportion of infectious individuals that die from the disease
N = 100000; % Population size

R0 = 2.1; % Basic reproduction number, R0 = beta/gamma
beta_M = 0.3; % Transmission rate
beta_I = 0.5;

I0 = 1; % Initial number of infectious individuals at time t=0
M0 = 1;

% Initial conditions: [S, E, I, R, D, Cumulative infections]
IC = zeros(1, 7);
IC(1) = N - 1; % Susceptible individuals
IC(2) = 0; % Exposed individuals
IC(3) = M0;
IC(4) = I0; % Infectious individuals
IC(5) = 0; % Recovered individuals
IC(6) = 0; % Deceased individuals
IC(7) = I0; % Cumulative infections

% Time span for the simulation
tf = 0:1:200;

% Solve the ODE system using ode45
[t, x] = ode45(@A2_semir_rhs, tf, IC, [], beta_M, beta_I, k, gamma_M, gamma_I, fat);

% Plot the model solutions
figure;

subplot(4, 2, 1);
plot(t, x(:, 1), 'b', 'LineWidth', 2);
ylabel('S(t) - Susceptible');
set(gca, 'FontSize', 16);
grid on;

subplot(4, 2, 2);
plot(t, x(:, 2), 'm', 'LineWidth', 2);
ylabel('E(t) - Exposed');
set(gca, 'FontSize', 16);
grid on;

subplot(4, 2, 3);
plot(t, x(:, 3), 'm', 'LineWidth', 2);
ylabel('M(t) - Mildly Symptomatics');
set(gca, 'FontSize', 16);
grid on;

subplot(4, 2, 4);
plot(t, x(:, 4), 'r', 'LineWidth', 2);
ylabel('I(t) - Infected');
set(gca, 'FontSize', 16);
grid on;

subplot(4, 2, 5);
plot(t, x(:, 5), 'g', 'LineWidth', 2);
ylabel('R(t) - Recovered');
set(gca, 'FontSize', 16);
grid on;

subplot(4, 2, 6);
plot(t, x(:, 6), 'k', 'LineWidth', 2);
ylabel('D(t) - Deceased');
xlabel('Time (days)');
set(gca, 'FontSize', 16);
grid on;

subplot(4, 2, 7);
plot(t, x(:, 7), 'm', 'LineWidth', 2);
ylabel('Cumulative Infections');
xlabel('Time (days)');
set(gca, 'FontSize', 16);
grid on;

set(gcf, 'Color', 'white');
end

% Source: A2_Analysis_plot2.m
function A2_Analysis_plot2()
% Parameter values
k = 1/2; % Rate of progression from exposed to infectious
gamma_M = 1/2; % Removal rate for mildly symptomatic
gamma_I = 1/3; % Removal rate for infected individuals
fat = 0.08; % Proportion of infectious individuals that die from the disease
N = 100000; % Population size
beta_I = 0.5; % Fixed transmission rate for infected individuals

I0 = 1; % Initial number of infectious individuals at time t=0
M0 = 1; % Initial number of mildly symptomatic individuals

% Initial conditions: [S, E, M, I, R, D, Cumulative infections]
IC = zeros(1, 7);
IC(1) = N - 1; % Susceptible individuals
IC(2) = 0; % Exposed individuals
IC(3) = M0; % Mildly symptomatic individuals
IC(4) = I0; % Infectious individuals
IC(5) = 0; % Recovered individuals
IC(6) = 0; % Deceased individuals
IC(7) = I0; % Cumulative infections

% Time span for the simulation
tf = 0:1:200;

% Range of beta_M values (varying mildly symptomatic infectiousness)
beta_M_values = linspace(0.1, 0.5, 3); % You can change the number of points

% Figure setup
figure;
colors = ['b', 'm', 'r', 'g', 'k']; % Colors for different variables

for j = 1:length(beta_M_values)
    beta_M = beta_M_values(j);
    
    % Solve the ODE system for each value of beta_M
    [t, x] = ode45(@A2_Analysis_plot2_rhs, tf, IC, [], beta_M, beta_I, k, gamma_M, gamma_I, fat);
    
    % Plot the results
    subplot(3, 2, 1);
    plot(t, x(:, 1), colors(j), 'LineWidth', 2);
    hold on;
    ylabel('S(t) - Susceptible');
    set(gca, 'FontSize', 12);
    grid on;

    subplot(3, 2, 2);
    plot(t, x(:, 2), colors(j), 'LineWidth', 2);
    hold on;
    ylabel('E(t) - Exposed');
    set(gca, 'FontSize', 12);
    grid on;

    subplot(3, 2, 3);
    plot(t, x(:, 3), colors(j), 'LineWidth', 2);
    hold on;
    ylabel('M(t) - Mildly Symptomatic');
    set(gca, 'FontSize', 12);
    grid on;

    subplot(3, 2, 4);
    plot(t, x(:, 4), colors(j), 'LineWidth', 2);
    hold on;
    ylabel('I(t) - Infected');
    set(gca, 'FontSize', 12);
    grid on;

    subplot(3, 2, 5);
    plot(t, x(:, 5), colors(j), 'LineWidth', 2);
    hold on;
    ylabel('R(t) - Recovered');
    xlabel('Time (days)');
    set(gca, 'FontSize', 12);
    grid on;
    
end

% Add legends and titles
subplot(3, 2, 1);
title('Susceptible Individuals');
legend(arrayfun(@(b) ['\beta_M = ', num2str(b)], beta_M_values, 'UniformOutput', false));

subplot(3, 2, 2);
title('Exposed Individuals');

subplot(3, 2, 3);
title('Mildly Symptomatic Individuals');

subplot(3, 2, 4);
title('Infected Individuals');

subplot(3, 2, 5);
title('Recovered Individuals');
legend(arrayfun(@(b) ['\beta_M = ', num2str(b)], beta_M_values, 'UniformOutput', false));

set(gcf, 'Color', 'white');

% Function definition for SEMIR model
end

% Source: A2_plotseihr.m
function A2_plotseihr()
% Parameter values
k = 1/2; 
gamma_I = 1/7; 
gamma_H = 1/14;
N = 100000; % Population size

R0 = 2.97; % Basic reproduction number, R0 = beta / (gamma + alpha) + beta_H / gamma_H
beta_I = 0.3; 
beta_H = 0.3;
alpha = 0.05;

I0 = 1; % Initial number of infectious individuals at time t=0

% Initial conditions: [S, E, I, R, D, Cumulative infections]
IC = zeros(1, 5);
IC(1) = N - I0; % Susceptible individuals
IC(2) = 0; % Exposed individuals
IC(3) = 0; % Infectious individuals
IC(4) = I0; %Hospitalized individuals
IC(5) = 0; % Recovered individuals

% Time span for the simulation
tf = 0:1:200;

% Solve the ODE system using ode45
[t, x] = ode45(@A2_seihr_rhs, tf, IC, [], beta_I, beta_H, k, gamma_I, gamma_H, alpha);

% Plot the model solutions
figure;

subplot(3, 2, 1);
plot(t, x(:, 1), 'b', 'LineWidth', 2);
ylabel('S(t) - Susceptible');
set(gca, 'FontSize', 16);
grid on;

subplot(3, 2, 2);
plot(t, x(:, 2), 'm', 'LineWidth', 2);
ylabel('E(t) - Exposed');
set(gca, 'FontSize', 16);
grid on;

subplot(3, 2, 3);
plot(t, x(:, 3), 'r', 'LineWidth', 2);
ylabel('I(t) - Infected');
set(gca, 'FontSize', 16);
grid on;

subplot(3, 2, 4);
plot(t, x(:, 4), 'k', 'LineWidth', 2);
ylabel('H(t) - Hospitalized');
xlabel('Time (days)');
set(gca, 'FontSize', 16);
grid on;

subplot(3, 2, 5);
plot(t, x(:, 5), 'g', 'LineWidth', 2);
ylabel('R(t) - Recovered');
set(gca, 'FontSize', 16);
grid on;

set(gcf, 'Color', 'white');
end

% Source: A2_plotseihr_alpha.m
function A2_plotseihr_alpha()
% Main script

% Parameter values
k = 1/2; 
gamma_I = 1/7; 
gamma_H = 1/14;
N = 100000; % Population size

% Infection rates
beta_I = 0.3; 
beta_H = 0.3;

I0 = 1; % Initial number of infectious individuals at time t=0

% Initial conditions: [S, E, I, H, R]
IC = [N - I0, 0, I0, 0, 0]; % Initial populations for Susceptible, Exposed, Infected, Hospitalized, Recovered

% Time span for the simulation
tf = 0:1:200;

% Define a range of alpha values to test
alpha_values = [0.01, 0.03, 0.05, 0.07, 0.1];

% Preallocate arrays for storing R0 and the results
R0_values = zeros(length(alpha_values), 1);
results = cell(length(alpha_values), 1);

% Loop over each alpha value
for i = 1:length(alpha_values)
    alpha = alpha_values(i);
    
    % Calculate R0 for the current alpha value
    R0_values(i) = (beta_I / (gamma_I + alpha)) + (alpha / (gamma_I + alpha)) * (beta_H / gamma_H);
    
    % Solve the ODE system using ode45
    [t, x] = ode45(@(t, x) A2_seihr_rhs(t, x, beta_I, beta_H, k, gamma_I, gamma_H, alpha), tf, IC);
    
    % Store the results
    results{i} = x;
end

% Plot the model solutions for different alpha values
figure;

for i = 1:length(alpha_values)
    % Extract the results for the current alpha
    x = results{i};
    
    % Plot each compartment over time for the current alpha
    subplot(3, 2, 1);
    plot(t, x(:, 1), 'LineWidth', 2); hold on;
    ylabel('S(t) - Susceptible');
    set(gca, 'FontSize', 16);
    grid on;
    
    subplot(3, 2, 2);
    plot(t, x(:, 2), 'LineWidth', 2); hold on;
    ylabel('E(t) - Exposed');
    set(gca, 'FontSize', 16);
    grid on;
    
    subplot(3, 2, 3);
    plot(t, x(:, 3), 'LineWidth', 2); hold on;
    ylabel('I(t) - Infected');
    set(gca, 'FontSize', 16);
    grid on;
    
    subplot(3, 2, 4);
    plot(t, x(:, 4), 'LineWidth', 2); hold on;
    ylabel('H(t) - Hospitalized');
    xlabel('Time (days)');
    set(gca, 'FontSize', 16);
    grid on;
    
    subplot(3, 2, 5);
    plot(t, x(:, 5), 'LineWidth', 2); hold on;
    ylabel('R(t) - Recovered');
    xlabel('Time (days)');
    set(gca, 'FontSize', 16);
    grid on;
end

% Annotate the plots with different alpha values
subplot(3, 2, 1);
legend(arrayfun(@(a) sprintf('\\alpha = %.2f, R0 = %.2f', a, R0_values(find(alpha_values == a))), alpha_values, 'UniformOutput', false), 'Location', 'Best');

subplot(3, 2, 6);
plot(alpha_values, R0_values, 'o-', 'LineWidth', 2);
xlabel('\alpha');
ylabel('R_0');
set(gca, 'FontSize', 16);
grid on;

set(gcf, 'Color', 'white');
end

% Source: A2_plotseihr_gammaH.m
function A2_plotseihr_gammaH()
% Main script

% Parameter values
k = 1/2; 
gamma_I = 1/7; 
alpha = 0.05; % Keep alpha fixed
N = 100000; % Population size

% Infection rates
beta_I = 0.3; 
beta_H = 0.3;

I0 = 1; % Initial number of infectious individuals at time t=0

% Initial conditions: [S, E, I, H, R]
IC = [N - I0, 0, I0, 0, 0]; % Initial populations for Susceptible, Exposed, Infected, Hospitalized, Recovered

% Time span for the simulation
tf = 0:1:200;

% Define a range of gamma_H values to test
gamma_H_values = [1/5, 1/7, 1/10, 1/12, 1/14];

% Preallocate arrays for storing R0 and the results
R0_values = zeros(length(gamma_H_values), 1);
results = cell(length(gamma_H_values), 1);

% Loop over each gamma_H value
for i = 1:length(gamma_H_values)
    gamma_H = gamma_H_values(i);
    
    % Calculate R0 for the current gamma_H value
    R0_values(i) = (beta_I / (gamma_I + alpha)) + (alpha / (gamma_I + alpha)) * (beta_H / gamma_H);
    
    % Solve the ODE system using ode45
    [t, x] = ode45(@(t, x) A2_seihr_rhs(t, x, beta_I, beta_H, k, gamma_I, gamma_H, alpha), tf, IC);
    
    % Store the results
    results{i} = x;
end

% Plot the model solutions for different gamma_H values
figure;

for i = 1:length(gamma_H_values)
    % Extract the results for the current gamma_H
    x = results{i};
    
    % Plot each compartment over time for the current gamma_H
    subplot(3, 2, 1);
    plot(t, x(:, 1), 'LineWidth', 2); hold on;
    ylabel('S(t) - Susceptible');
    set(gca, 'FontSize', 16);
    grid on;
    
    subplot(3, 2, 2);
    plot(t, x(:, 2), 'LineWidth', 2); hold on;
    ylabel('E(t) - Exposed');
    set(gca, 'FontSize', 16);
    grid on;
    
    subplot(3, 2, 3);
    plot(t, x(:, 3), 'LineWidth', 2); hold on;
    ylabel('I(t) - Infected');
    set(gca, 'FontSize', 16);
    grid on;
    
    subplot(3, 2, 4);
    plot(t, x(:, 4), 'LineWidth', 2); hold on;
    ylabel('H(t) - Hospitalized');
    xlabel('Time (days)');
    set(gca, 'FontSize', 16);
    grid on;
    
    subplot(3, 2, 5);
    plot(t, x(:, 5), 'LineWidth', 2); hold on;
    ylabel('R(t) - Recovered');
    xlabel('Time (days)');
    set(gca, 'FontSize', 16);
    grid on;
end

% Annotate the plots with different gamma_H values
subplot(3, 2, 1);
legend(arrayfun(@(g) sprintf('\\gamma_H = %.2f, R0 = %.2f', g, R0_values(find(gamma_H_values == g))), gamma_H_values, 'UniformOutput', false), 'Location', 'Best');

subplot(3, 2, 6);
plot(1./gamma_H_values, R0_values, 'o-', 'LineWidth', 2);
xlabel('1/\gamma_H (Days)');
ylabel('R_0');
set(gca, 'FontSize', 16);
grid on;

set(gcf, 'Color', 'white');
end

function dx = A1_sir_rhs(t, x, beta, gamma, fatality_rate)
    % SIR Model with Mortality
    % t: time variable (not used directly in this function but needed for ODE solvers)
    % x: state vector [S, I, R, D, C]
    % beta: transmission rate
    % gamma: recovery rate (1/infectious period)
    % fatality_rate: proportion of infectious individuals that die from the disease
    
    % Initialize the output vector
    dx = zeros(4, 1);
    
    % Unpack the state variables
    S = x(1); % Susceptible population
    I = x(2); % Infected population
    R = x(3); % Recovered population
    C = x(4); % Cumulative infections
    
    % Total population at time t (assuming no births or natural deaths)
    N = S + I + R;
    
    % Differential equations
    dx(1) = -beta * S * I / N;
    dx(2) = beta * S * I / N - gamma * I;
    dx(3) = gamma * I;
    dx(4) = beta * S * I / N;

end
function dx = A1_seir_rhs(t, x, beta, k, gamma, fatality_rate)
    % SIR Model with Mortality
    % t: time variable (not used directly in this function but needed for ODE solvers)
    % x: state vector [S, I, R, D, C]
    % beta: transmission rate
    % gamma: recovery rate (1/infectious period)
    % fatality_rate: proportion of infectious individuals that die from the disease
    
    % Initialize the output vector
    dx = zeros(5, 1);
    
    % Unpack the state variables
    S = x(1); % Susceptible population
    E = x(2); % Exposed population
    I = x(3); % Infected population
    R = x(4); % Recovered population
    C = x(5); % Cumulative infections
    
    % Total population at time t (assuming no births or natural deaths)
    N = S + E + I + R;
    
    % Differential equations
    dx(1) = -beta * S * I / N;
    dx(2) = beta * S * I / N - k * E;
    dx(3) = k * E - gamma * I;
    dx(4) = gamma * I;
    dx(5) = beta * S * I / N;

end
function dx = A1_semir_rhs(t, x, beta1, beta2, k, gamma1, gamma2, fat)
    % SIR Model with Mortality
    % t: time variable (not used directly in this function but needed for ODE solvers)
    % x: state vector [S, I, R, D, C]
    % beta: transmission rate
    % gamma: recovery rate (1/infectious period)
    % fatality_rate: proportion of infectious individuals that die from the disease
    
    % Initialize the output vector
    dx = zeros(6, 1);
    
    % Unpack the state variables
    S = x(1); % Susceptible population
    E = x(2); % Exposed population
    M = x(3);
    I = x(4); % Infected population
    R = x(5); % Recovered population
    C = x(6); % Cumulative infections
    
    % Total population at time t (assuming no births or natural deaths)
    N = S + E + M + I + R;
    
    % Differential equations
    dx(1) = - beta1 * S * I / N - beta2 * S * M / N;
    dx(2) = beta1 * S * I / N + beta2 * S * M / N - k * E;
    dx(3) = k * E - gamma1 * M;
    dx(4) = gamma1 * M - gamma2 * I;
    dx(5) = gamma2 * I;
    dx(6) = beta1 * S * I / N + beta2 * S * M / N;
end
function dx = A1_new_seir_rhs(t, x, beta, k, gamma, fat)
    % x(1) = S, x(2) = E, x(3) = I, x(4) = R, x(5) = C
    S = x(1);
    E = x(2);
    I = x(3);
    R = x(4);
    C = x(5);
    
    % Differential equations
    dS = -beta * S * I / (S + E + I + R);
    dE = beta * S * I / (S + E + I + R) - k * E;
    dI = k * E - gamma * I;
    dR = gamma * (1 - fat) * I;
    dC = k * E;  % Cumulative infections include all infected

    % Return derivatives
    dx = [dS; dE; dI; dR; dC];
end
function dx = A2_seir_rhs(t, x, beta1, beta2, k, gamma1, gamma2, fat)
    % SEIR Model with Mortality
    % t: time variable (not used directly in this function but needed for ODE solvers)
    % x: state vector [S, E, I, R, D, C]
    % beta: transmission rate
    % k: rate of progression from exposed to infectious
    % gamma: recovery rate (1/infectious period)
    % fatality_rate: proportion of infectious individuals that die from the disease

    % Initialize the output vector
    dx = zeros(7, 1);
    
    % Unpack the state variables
    S = x(1); % Susceptible population
    E = x(2); % Exposed population
    M = x(3); % Mildly Symptomatic population
    I = x(4); % Infected population
    R = x(5); % Recovered population
    D = x(6); % Deceased population
    C = x(7); % Cumulative infections

    % Total population at time t (assuming no births or natural deaths)
    N = S + E + M + I + R;
    
    % Differential equations
    dx(1) = -beta1 * S * I / N - beta2 * S * M / N;
    dx(2) = beta1 * S * I / N + beta2 * S * M / N - k * E;
    dx(3) = k * E - gamma1 * M;
    dx(4) = gamma1 * M - gamma2 * I;
    dx(5) = gamma2 * I;
    dx(6) = gamma2 * I * fat;
    dx(7) = beta1 * S * I / N + beta2 * S * M / N;

end
function dx = A2_semir_rhs(t, x, beta_M, beta_I, k, gamma_M, gamma_I, fat)
    % SEIR Model with Mortality
    % t: time variable (not used directly in this function but needed for ODE solvers)
    % x: state vector [S, E, I, R, D, C]
    % beta: transmission rate
    % k: rate of progression from exposed to infectious
    % gamma: recovery rate (1/infectious period)
    % fatality_rate: proportion of infectious individuals that die from the disease

    % Initialize the output vector
    dx = zeros(7, 1);
    
    % Unpack the state variables
    S = x(1); % Susceptible population
    E = x(2); % Exposed population
    M = x(3); % Mildly Symptomatic population
    I = x(4); % Infected population
    R = x(5); % Recovered population
    D = x(6); % Deceased population
    C = x(7); % Cumulative infections

    % Total population at time t (assuming no births or natural deaths)
    N = S + E + M + I + R;
    
    % Differential equations
    dx(1) = -beta_M * S * M / N - beta_I * S * I / N;
    dx(2) = beta_M * S * M / N + beta_I * S * I / N - k * E;
    dx(3) = k * E - gamma_M * M;
    dx(4) = gamma_M * M - gamma_I * I;
    dx(5) = gamma_I * I;
    dx(6) = gamma_I * I * fat;
    dx(7) = beta_M * S * M / N + beta_I * S * I / N;

end
function dx = A2_Analysis_plot2_rhs(t, x, beta_M, beta_I, k, gamma_M, gamma_I, fat)

    % State variables
    S = x(1); % Susceptible
    E = x(2); % Exposed
    M = x(3); % Mildly symptomatic
    I = x(4); % Infected
    R = x(5); % Recovered
    D = x(6); % Deceased
    CumI = x(7); % Cumulative infections
    
    N = S + E + M + I + R; % Total population
    
    % System of differential equations
    dS = -(beta_M * M + beta_I * I) * S / N; % Susceptible
    dE = (beta_M * M + beta_I * I) * S / N - k * E; % Exposed
    dM = k * E - gamma_M * M; % Mildly symptomatic
    dI = gamma_M * M - gamma_I * I; % Infected
    dR = (1 - fat) * gamma_I * I; % Recovered
    dD = fat * gamma_I * I; % Deceased
    dCumI = gamma_M * M; % Cumulative infections
    
    % Return the derivatives
    dx = [dS; dE; dM; dI; dR; dD; dCumI];
end
function dx = A2_seihr_rhs(t, x, beta_I, beta_H, k, gamma_I, gamma_H,alpha)
    % SEIR Model with Hospitalized compartment
    % t: time variable (not used directly in this function but needed for ODE solvers)
    % x: state vector [S, E, I, H, R]
   

    % Initialize the output vector
    dx = zeros(5, 1);
    
    % Unpack the state variables
    S = x(1); % Susceptible population
    E = x(2); % Exposed population
    I = x(3); % Infected population
    H = x(4); % Hospitalized and Infectious population
    R = x(5); % Recovered population
    

    % Total population at time t (assuming no births or natural deaths)
    N = S + E + I + H + R;
    
    % Differential equations
    dx(1) = -beta_I * I / N * S - beta_H * H / N * S;
    dx(2) = beta_I * I / N * S + beta_H * H / N * S - k * E;
    dx(3) = k * E - gamma_I * I - alpha * I;
    dx(4) = alpha * I - gamma_H * H;
    dx(5) = gamma_I * I + gamma_H * H;
end
