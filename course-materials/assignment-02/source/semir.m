function dx = semir(t, x, beta_M, beta_I, k, gamma_M, gamma_I, fat)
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
    dx(1) = -beta_M * S * M / N - beta_I * S * I / N;                   % dS/dt: Susceptible individuals
    dx(2) = beta_M * S * M / N + beta_I * S * I / N - k * E;            % dE/dt: Exposed individuals
    dx(3) = k * E - gamma_M * M;                   % dI/dt: Infectious individuals
    dx(4) = gamma_M * M - gamma_I * I;    % dR/dt: Recovered individuals
    dx(5) = gamma_I * I;
    dx(6) = gamma_I * I * fat;           % dD/dt: Deceased individuals
    dx(7) = beta_M * S * M / N + beta_I * S * I / N;                               % dC/dt: Cumulative infections

    % The output vector dx contains the derivatives of [S, E, I, R, D, C]
end
