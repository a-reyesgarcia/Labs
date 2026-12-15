%% A short test script to test the getPWL function

% define x axis
x = -5:0.1:5;

% Define coefficients for lines
lines.gradients = [2 1]; %-0.1
lines.intercepts = [-1 1]; %0
lines.split = 0;

% Call function
y = getPWL(lines,x);

% Plot results
plot(x,y,'b-.')

