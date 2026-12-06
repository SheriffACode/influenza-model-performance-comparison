close all;
clear;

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
[t, x] = ode45(@semir, tf, IC, [], beta1, beta2, k, gamma1, gamma2, fat);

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
