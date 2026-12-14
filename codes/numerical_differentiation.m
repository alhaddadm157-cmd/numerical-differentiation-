clc;
clear;
format long g;

% Define the function
f = @(x) -0.1*x.^4 - 0.15*x.^3 - 0.5*x.^2 - 0.25*x + 1.2;

% Exact derivative
df_exact = @(x) -0.4*x.^3 - 0.45*x.^2 - x - 0.25;

% Given values
x = 0.5;
h_values = [0.5, 0.25];

% Calculate exact derivative
exact_answer = df_exact(x);

fprintf('Exact Derivative = %.10f\n\n', exact_answer);

% Loop for different h values
for k = 1:length(h_values)

    h = h_values(k);

    % Function values
    fx = f(x);
    fx_plus = f(x+h);
    fx_minus = f(x-h);

    % Numerical differentiation
    Forward = (fx_plus - fx)/h;

    Backward = (fx - fx_minus)/h;

    Centered = (fx_plus - fx_minus)/(2*h);

    % Absolute Errors
    Error_Forward = abs(exact_answer - Forward);

    Error_Backward = abs(exact_answer - Backward);

    Error_Centered = abs(exact_answer - Centered);

    % Relative Percentage Errors
    Relative_Forward = (Error_Forward/abs(exact_answer))*100;

    Relative_Backward = (Error_Backward/abs(exact_answer))*100;

    Relative_Centered = (Error_Centered/abs(exact_answer))*100;

    % Display results
    fprintf('====================================\n');
    fprintf('For h = %.4f\n',h);
    fprintf('====================================\n');

    fprintf('Forward Difference = %.10f\n',Forward);
    fprintf('Absolute Error     = %.10f\n',Error_Forward);
    fprintf('Relative Error     = %.6f %%\n\n',Relative_Forward);

    fprintf('Backward Difference = %.10f\n',Backward);
    fprintf('Absolute Error      = %.10f\n',Error_Backward);
    fprintf('Relative Error      = %.6f %%\n\n',Relative_Backward);

    fprintf('Centered Difference = %.10f\n',Centered);
    fprintf('Absolute Error      = %.10f\n',Error_Centered);
    fprintf('Relative Error      = %.6f %%\n\n',Relative_Centered);

end
