close all;
clear;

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
    [t, x] = ode45(@seir, tf, IC, [], beta, k, gamma, fat);
    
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
function dx = seir(t, x, beta, k, gamma, fat)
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
