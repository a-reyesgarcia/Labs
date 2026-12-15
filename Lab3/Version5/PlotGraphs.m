function PlotGraphs(A,V,H,m,t)
%PlotGraphs(A,V,H,t)
%A function to plot a graph of acceleration, velocity, height, and fuel
%mass on 4 separate plots on the same figure all with respect to time
    hold on
    tiledlayout(4,1)
    tile=tiledlayout(4,1);
    title(tile,'Version5: Variable Drag')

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
    [minValAcc,indexAcc] = min(A);
    text(t(1,indexAcc),minValAcc,strcat('Minimum Acceleration is  ',num2str(minValAcc),'at time',num2str(t(1,indexAcc))))
    [maxValAcc,MindexAcc] = max(A);
    text(t(1,MindexAcc),maxValAcc,strcat('Maximum Acceleration is  ',num2str(maxValAcc),'at time',num2str(t(1,MindexAcc))))

    nexttile

    plot(t,m,'g')
    xlabel('time(s)')
    ylabel('fuel mass (kg)')
    [minVal,index] = min(m);
    text(t(1,index),minVal,strcat('Minimum Fuel Mass is  ',num2str(minVal),'at time',num2str(t(1,index))))
    hold off