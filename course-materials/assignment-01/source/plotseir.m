close all;
clear;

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
[t, x] = ode45(@seir, tf, IC, [], beta, k, gamma, fat);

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
