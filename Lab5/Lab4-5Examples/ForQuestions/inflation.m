%% Script to show Time for prices to double with 2% inflation.

%% Clear workspace
clear variables
clc
close all

%% Initialise key values
price = 1;    % The initial cost of the item
year = 0;     %  the time in years
 
% Loop until price doubles (reaches 2) 
while (price < 2)
    price = price * 1.02;   %  Increase the price by 2%
    year = year + 1;        %  Increase the year by one
    % Display the results
    messageYear = ['Year: ',num2str(year)];
    messagePrice = ['Price: ',num2str(price)];
    disp([messageYear,' ',messagePrice]);  %  Add the next row to the table   
end