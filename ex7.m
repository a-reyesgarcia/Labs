% Solves the integral of 3x^2 +1 by trapezium rule
%Andres Reyes Garcia - 04/11/2025
% Clear workspace and Command Windows
clear variables
clc

% Declares the value of h
h = 0.1;

% Declares the x values
x = 0:h:1;

% Declares initial f value
f1 = 3*x(1)^2 + 1;

% Declares final f value
fn = 3*x(end)^2 + 1;

% Determine the value of n
n = (x(end) - x(1))/h;

% Sets the sum to 0
sum = 0;

% Compute the summation of fk
for k = 2:n
    temp = 3*x(k)^2 +1;
    sum = sum+temp;
end

% Carry out the trapezium rule equation

y = (f1+fn)*(h/2)+h*sum;

% Find the difference in the value compared to the true value of 2

Difference = 2-y

% As h becomes smaller the error becomes smaller as well at a rate several
% orders of magnitude faster







