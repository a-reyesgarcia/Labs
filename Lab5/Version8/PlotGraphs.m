function PlotGraphs(VL,MA,FL,TV,PWL)
%PlotGraphs(A,V,H,t)
%A function to plot a graph of landing velocity, Maximum acceleration and
%Fuel Left on 3 separate plots on the same figure all with respect to
%target velocity at mid point Height
%Author: Andres Reyes Garcia, Date: 10/03/2026
    hold on
    tiledlayout(3,1)
    tile=tiledlayout(3,1);
    title(tile,'Version 8: Results from Multiple PWLs with Gain = 1000')

    nexttile
    plot(TV,VL,'r--o')
    ylabel('Landing Velocity (m/s)')
    nexttile


    plot(TV,MA,'r--o')
    ylabel('Max Acceleration (ms^-2)')
    nexttile

    plot(TV,FL,'r--o')
    xlabel('Target Velocity (m/s) at Height of 1500m')
    ylabel('fuel left (kg)')
    hold off

    figure 
    h = 0:1:3000;
    plot(h,PWL);
    xlabel('Height (m)')
    ylabel('Target velocity (m/s)')
    title('Plot of all Flight Paths tested')
    grid on