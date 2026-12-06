function dx = seihr(t, x, beta_I, beta_H, k, gamma_I, gamma_H,alpha)
    % SEIR Model with Hospitalized compartment
    % t: time variable (not used directly in this function but needed for ODE solvers)
    % x: state vector [S, E, I, H, R]
   

    % Initialize the output vector
    dx = zeros(5, 1);
    
    % Unpack the state variables
    S = x(1); % Susceptible population
    E = x(2); % Exposed population
    I = x(3); % Infected population
    H = x(4); % Hospitalized and Infectious population
    R = x(5); % Recovered population
    

    % Total population at time t (assuming no births or natural deaths)
    N = S + E + I + H + R;
    
    % Differential equations
    dx(1) = -beta_I * I / N * S - beta_H * H / N * S;
    dx(2) = beta_I * I / N * S + beta_H * H / N * S - k * E;
    dx(3) = k * E - gamma_I * I - alpha * I;
    dx(4) = alpha * I - gamma_H * H;
    dx(5) = gamma_I * I + gamma_H * H;
    % The output vector dx contains the derivatives of [S, E, I, R, D, C]
end
