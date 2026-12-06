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
    R0_values(i) = (beta_I / (gamma_I + alpha)) + (beta_H / gamma_H);
    
    % Solve the ODE system using ode45
    [t, x] = ode45(@(t, x) seihr(t, x, beta_I, beta_H, k, gamma_I, gamma_H, alpha), tf, IC);
    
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
