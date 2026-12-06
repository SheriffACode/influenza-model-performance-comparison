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
    [t, x] = ode45(@semir, tf, IC, [], beta_M, beta_I, k, gamma_M, gamma_I, fat);
    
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
function dx = semir(t, x, beta_M, beta_I, k, gamma_M, gamma_I, fat)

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
