% 1. Linear Algebra
% Solving a partiular set of simultaneous equations
% Andres Reyes Garcia - 04/11/2025
% Clear workspace and Command Windows
clear variables
clc

% Set up the matrix of coefficients
A = [2 3 7 1; 1 0.5 1 2; 3 1 1 -3; -1 1 3 1];
% Set up the matrix of Constants
B = [21;11;-8;10];

% Solving for the values of the variables by inverse matrix
x = inv(A)*B;

% Check the answers are correct
A*x == B
