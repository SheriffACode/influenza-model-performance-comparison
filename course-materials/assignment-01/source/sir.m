function dx = sir(t, x, beta, gamma, fatality_rate)
    % SIR Model with Mortality
    % t: time variable (not used directly in this function but needed for ODE solvers)
    % x: state vector [S, I, R, D, C]
    % beta: transmission rate
    % gamma: recovery rate (1/infectious period)
    % fatality_rate: proportion of infectious individuals that die from the disease
    
    % Initialize the output vector
    dx = zeros(4, 1);
    
    % Unpack the state variables
    S = x(1); % Susceptible population
    I = x(2); % Infected population
    R = x(3); % Recovered population
    C = x(4); % Cumulative infections
    
    % Total population at time t (assuming no births or natural deaths)
    N = S + I + R;
    
    % Differential equations
    dx(1) = -beta * S * I / N;                   % dS/dt: Susceptible individuals
    dx(2) = beta * S * I / N - gamma * I;        % dI/dt: Infected individuals
    dx(3) = gamma * I;                        % dR/dt: Recovered individuals
    dx(4) = beta * S * I / N;                    % dC/dt: Cumulative infections

    % The output vector dx contains the derivatives of [S, I, R, C]
end
