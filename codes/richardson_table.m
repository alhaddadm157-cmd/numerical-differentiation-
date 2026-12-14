clc;
clear;
format long g;

% Define function
g = @(x) x.^cos(x);

% Exact derivative
dg_exact = @(x) g(x)*(cos(x)/x-sin(x)*log(x));

% Given values
x = 0.6;
h0 = 0.1;
n = 3;

% Exact answer
Exact = dg_exact(x);

% Create Richardson table
D = NaN(n,n);

% Calculate first column using Central Difference
h = h0;

for i = 1:n

    D(i,1) = (g(x+h)-g(x-h))/(2*h);

    h = h/2;

end

% Calculate remaining Richardson columns
for i = 2:n

    for j = 2:i

        factor = 4^(j-1);

        D(i,j) = (factor*D(i,j-1)-D(i-1,j-1)) ...
                 /(factor-1);

    end

end

% Best approximation
Richardson = D(n,n);

% Absolute Error
Absolute_Error = abs(Exact-Richardson);

% Relative Percentage Error
Relative_Error = Absolute_Error/abs(Exact)*100;

% Display results
fprintf('Exact Derivative = %.12f\n\n',Exact);

fprintf('Richardson Table:\n');
disp(D);

fprintf('Best Richardson Estimate = %.12f\n',Richardson);

fprintf('Absolute Error = %.12f\n',Absolute_Error);

fprintf('Relative Percentage Error = %.8f %%\n',Relative_Error);
