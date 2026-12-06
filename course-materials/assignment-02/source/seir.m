function dx = semir(t, x, beta1, beta2, k, gamma1, gamma2, fat)
    % SEIR Model with Mortality
    % t: time variable (not used directly in this function but needed for ODE solvers)
    % x: state vector [S, E, I, R, D, C]
    % beta: transmission rate
    % k: rate of progression from exposed to infectious
    % gamma: recovery rate (1/infectious period)
    % fatality_rate: proportion of infectious individuals that die from the disease

    % Initialize the output vector
    dx = zeros(7, 1);
    
    % Unpack the state variables
    S = x(1); % Susceptible population
    E = x(2); % Exposed population
    M = x(3); % Mildly Symptomatic population
    I = x(4); % Infected population
    R = x(5); % Recovered population
    D = x(6); % Deceased population
    C = x(7); % Cumulative infections

    % Total population at time t (assuming no births or natural deaths)
    N = S + E + + M + I + R;
    
    % Differential equations
    dx(1) = -beta1 * S * I / N - beta2 * S * M / N;                   % dS/dt: Susceptible individuals
    dx(2) = beta1 * S * I / N + beta2 * S * M / N - k * E;            % dE/dt: Exposed individuals
    dx(3) = k * E - gamma1 * M;                   % dI/dt: Infectious individuals
    dx(4) = gamma1 * M - gamma2 * I;    % dR/dt: Recovered individuals
    dx(5) = gamma2 * I;
    dx(6) = gamma * I * fat;           % dD/dt: Deceased individuals
    dx(7) = beta1 * S * I / N + beta2 * S * M / N;                               % dC/dt: Cumulative infections

    % The output vector dx contains the derivatives of [S, E, I, R, D, C]
end
