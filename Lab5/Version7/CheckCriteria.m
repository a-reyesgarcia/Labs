function [vLand,FuelLeft,maxAcc] = CheckCriteria(A,V,M)
% Given row vectors of results for acceleration, velocity, height, time and fuelmass,
% return a message that states if each criteria is passed. Also output key values:
% velocity at landing, fuelmass at landing, max acceleration.
maxAcc = max(abs(A));
vLand = V(end);
FuelLeft = M(end);
if -2 <= vLand && vLand <= 0
    disp(strcat("Landing velocity is:  ",num2str(vLand)," Criteria #1 passed"))
else
    disp(strcat("Landing velocity is:  ",num2str(vLand)," Criteria #1 failed"))
end
if FuelLeft > 0
    disp(strcat("Landing Fuel Mass is:  ",num2str(FuelLeft)," Criteria #2 passed"))
else
    disp(strcat("Landing Fuel Mass is:  ",num2str(FuelLeft)," Criteria #2 failed"))
end
if abs(maxAcc) <= 9.81*6
    disp(strcat("Max acceleration is: ",num2str(maxAcc)," Criteria #3 passed"))
else
    disp(strcat("Max acceleration is: ",num2str(maxAcc)," Criteria #3 failed"))
end

end