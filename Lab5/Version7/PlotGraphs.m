function PlotGraphs(A,V,H,m,t,TV)
%PlotGraphs(A,V,H,t)
%A function to plot a graph of acceleration, velocity, height, and fuel
%mass on 4 separate plots on the same figure all with respect to time
%Author: Andres Reyes Garcia, Date: 10/03/2026
    hold on
    tiledlayout(4,1)
    tile=tiledlayout(4,1);
    title(tile,'Version 7: Piecewise Linear Target Velocity')

    nexttile
    plot(t,H,'r')
    xlabel('time(s)')
    ylabel('height (m)')
    [minValHeight,indexHeight] = min(H);
    text(t(1,indexHeight),minValHeight,strcat('Landing occurs  at time ',num2str(t(1,indexHeight))))
    nexttile

    hold on
    plot(t,V,'b')
    plot(t,TV,'k--')
    xlabel('time(s)')
    ylabel('Velocity (ms^-1)')
    text(t(1,indexHeight-1),V(1,indexHeight-1),strcat('Landing Velocity is ',num2str(V(1,indexHeight-1))))
    legend('Lander Velocity','Target Velocity')
    nexttile
    hold off

    plot(t,A,'g')
    xlabel('time(s)')
    ylabel('acceleration (ms^-2)')
    [minValAcc,indexAcc] = min(A);
    text(t(1,indexAcc),minValAcc,strcat('Minimum Acceleration is  ',num2str(minValAcc),'at time',num2str(t(1,indexAcc))))
    [maxValAcc,MindexAcc] = max(A);
    text(t(1,MindexAcc),maxValAcc,strcat('Maximum Acceleration is  ',num2str(maxValAcc),'at time',num2str(t(1,MindexAcc))))

    nexttile

    plot(t,m,'g')
    xlabel('time(s)')
    ylabel('fuel mass (kg)')
    text(t(1,indexHeight),m(1,indexHeight),strcat('Fuel Mass at landing is  ',num2str(m(1,indexHeight))))
    hold off