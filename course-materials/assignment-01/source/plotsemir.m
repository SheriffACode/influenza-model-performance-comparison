close all;
clear;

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
[t, x] = ode45(@semir, tf, IC, [], beta1, beta2, k, gamma1, gamma2, fat);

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
