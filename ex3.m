% Will calcuate the roots of the equation y^3 + py + q = 0
% Andres Reyes Garcia - 04/11/2025
% Clear workspace and Command Windows
clear variables
clc
% define the values of the coefficients p and q
p = -13
q = 12

% Determine A which will be used to find the roots

A = ( (-q/2)+sqrt( ( (q^2)/4)+( (p^3)/27) ) )^(1/3)

% Determine B which will be used to find the roots
B = ((-q/2)-sqrt(((q^2)/4)+((p^3)/27)))^(1/3)

% Find the first roots of the equation
y1 = A+B

% Find the second root of the equation
y2 = -0.5*(A+B) - sqrt(-1)*(sqrt(3)/2)*(A-B)

% Find the third root of the equation
y3 = -0.5 *(A+B) + sqrt(-1)*(sqrt(3)/2)*(A-B)

% Put the solutions into a column vector
v = [y1;y2;y3]

% Check the equation is correct
test = v.^3 - 13*v +12

% There is small differences in the values from 0. However these are very
% small errors (*10^-14) so is likely to be caused by MatLab storing the
% values as doubles to 16 decimal places. So when the value of the roots is
% calculated there is a small error (-4.44e-16) and so when it is the error becomes greater leading to non zero values. 







