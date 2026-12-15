function PlotGraphs(A,V,H,t)
%PlotGraphs(A,V,H,t)
%A function to plot a graph of acceleration, velocity, and height on 3
%separate plots on the same figure all with respect to time
    hold on
    tiledlayout(3,1)
    tile=tiledlayout(3,1);
    title(tile,'Version3: Constant Mass and Variable Thrust Model with structures')

    nexttile
    plot(t,H,'r')
    xlabel('time(s)')
    ylabel('height (m)')
    nexttile

    plot(t,V,'b')
    xlabel('time(s)')
    ylabel('Velocity (ms^-1)')
    nexttile

    plot(t,A,'g')
    xlabel('time(s)')
    ylabel('acceleration (ms^-2)')
    hold off