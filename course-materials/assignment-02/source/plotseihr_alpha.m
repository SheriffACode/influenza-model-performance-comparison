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
    R0_values(i) = (beta_I / (gamma_I + alpha)) + (beta_H / gamma_H);
    
    % Solve the ODE system using ode45
    [t, x] = ode45(@(t, x) seihr(t, x, beta_I, beta_H, k, gamma_I, gamma_H, alpha), tf, IC);
    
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
