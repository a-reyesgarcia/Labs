%% Script to show Time for prices to double with 2% inflation 
% Includes safety net to avoid infinite loops, using variable numIterations

%% Clear workspace
clear variables
clc
close all

%% Initialise key values
price = 1;         % Initial cost of the item
year = 0;          % Time in years
Iterations = 0; % A counter for number of iterations
 
%% Loop until price doubles (reaches 2) 
while (price < 2) && Iterations < 10000
    price = price * 0.99;   %  Increase the price by 2%
    year = year + 1;        %  Increase the year by one

    % Display the results
    messageYear = ['Year: ',num2str(year)];
    messagePrice = ['Price: ',num2str(price)];
    disp([messageYear,' ',messagePrice]);  %  Add the next row to the table 

    % Increase the iteration counter
    Iterations = Iterations+1;
end