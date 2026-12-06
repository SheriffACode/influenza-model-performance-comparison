close all;
clear;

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
[t, x] = ode45(@seihr, tf, IC, [], beta_I, beta_H, k, gamma_I, gamma_H, alpha);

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
