function dx = semir(t, x, beta1, beta2, k, gamma1, gamma2, fat)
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
    dx(1) = - beta1 * S * I / N - beta2 * S * M / N;                   % dS/dt: Susceptible individuals
    dx(2) = beta1 * S * I / N + beta2 * S * M / N - k * E;        % dI/dt: Infected individuals
    dx(3) = k * E - gamma1 * M;                        % dR/dt: Recovered individuals
    dx(4) = gamma1 * M - gamma2 * I;
    dx(5) = - gamma2 * I;                    % dC/dt: Cumulative infections
    dx(6) = beta1 * S * I / N + beta2 * S * M / N;
    % The output vector dx contains the derivatives of [S, I, R, C]
end
