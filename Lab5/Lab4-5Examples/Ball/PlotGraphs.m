
function PlotGraphs(V,H,T)
% Given vectors of Velocity (V), Height (H) and Time (T)
% Return one Figure with two axes: Time vs Height, Time vs Velocity

%% Allow user to set key parameters
LW = 3; % Set the Line Width

%% Height Graph
subplot(2,1,1)            %Top Graph
plot(T,H,'b','LineWidth',LW)
xlabel('Time (s)')
ylabel('Height (m)')
grid
title('Simulation of a Ball Being Thrown')

%% Velocity Graph
subplot(2,1,2)            % Bottom Graph
plot(T,V,'r','LineWidth',LW)
xlabel('Time (s)')
ylabel('Velocity (m/s)')
grid
