clc;
clear;
format long g;

% Define function
f = @(x) -0.1*x.^4 - 0.15*x.^3 ...
         -0.5*x.^2 - 0.25*x + 1.2;

% Exact derivative
df_exact = @(x) -0.4*x.^3 - 0.45*x.^2 - x - 0.25;

% Given values
x = 0.5;
h = 0.5;

% Exact answer
Exact = df_exact(x);

% Centered Difference for h
phi_h = (f(x+h)-f(x-h))/(2*h);

% Centered Difference for h/2
phi_h2 = (f(x+h/2)-f(x-h/2))/h;

% Richardson Extrapolation
Richardson = (4*phi_h2-phi_h)/3;

% Absolute Errors
Error_h = abs(Exact-phi_h);

Error_h2 = abs(Exact-phi_h2);

Error_Richardson = abs(Exact-Richardson);

% Relative Percentage Errors
Relative_h = Error_h/abs(Exact)*100;

Relative_h2 = Error_h2/abs(Exact)*100;

Relative_Richardson = Error_Richardson/abs(Exact)*100;

% Display results
fprintf('Exact Derivative = %.10f\n\n',Exact);

fprintf('Centered Difference h = %.10f\n',phi_h);
fprintf('Absolute Error = %.10f\n',Error_h);
fprintf('Relative Error = %.6f %%\n\n',Relative_h);

fprintf('Centered Difference h/2 = %.10f\n',phi_h2);
fprintf('Absolute Error = %.10f\n',Error_h2);
fprintf('Relative Error = %.6f %%\n\n',Relative_h2);

fprintf('Richardson Extrapolation = %.10f\n',Richardson);
fprintf('Absolute Error = %.10f\n',Error_Richardson);
fprintf('Relative Error = %.6f %%\n',Relative_Richardson);
