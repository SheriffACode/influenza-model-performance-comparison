close all;
clear;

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
[t, x] = ode45(@sir, tf, IC, [], beta, gamma, fat);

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
