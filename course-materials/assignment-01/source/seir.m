function dx = seir(t, x, beta, k, gamma, fatality_rate)
    % SIR Model with Mortality
    % t: time variable (not used directly in this function but needed for ODE solvers)
    % x: state vector [S, I, R, D, C]
    % beta: transmission rate
    % gamma: recovery rate (1/infectious period)
    % fatality_rate: proportion of infectious individuals that die from the disease
    
    % Initialize the output vector
    dx = zeros(5, 1);
    
    % Unpack the state variables
    S = x(1); % Susceptible population
    E = x(2); % Exposed population
    I = x(3); % Infected population
    R = x(4); % Recovered population
    C = x(5); % Cumulative infections
    
    % Total population at time t (assuming no births or natural deaths)
    N = S + E + I + R;
    
    % Differential equations
    dx(1) = -beta * S * I / N;                   % dS/dt: Susceptible individuals
    dx(2) = beta * S * I / N - k * E;        % dI/dt: Infected individuals
    dx(3) = k * E - gamma * I;                        % dR/dt: Recovered individuals
    dx(4) = gamma * I;
    dx(5) = beta * S * I / N;                    % dC/dt: Cumulative infections

    % The output vector dx contains the derivatives of [S, I, R, C]
end
