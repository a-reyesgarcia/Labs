%% Script to solve the equation x - cos(x)  = 0

%% Clear workspace
clear variables
clc
close all

%% Initialise guesses for each value
x = 0;             % The initial value of x
k = 0;             % Counter for number of iterations
err = 1;           % The initial error to get things started

%% Loop until x – cos(x) are sufficiently close to each other
while (err >= 1e-8)
    % Find the next x and increase iteration count
    x = cos(x);              
    k = k + 1;              
    
    % Calculate the error and display the results as |x-cos(x)| = error
    err = abs(cos(x) - x);   
	disp(['|',num2str(x),' - cos(',num2str(x),')|=',num2str(err)]);
end