function [vLand,FuelLeft,maxAcc] = CheckCriteria(A,V,M)
% Given row vectors of results for acceleration, velocity, height, time and fuelmass,
% return a message that states if each criteria is passed. Also output key values:
% velocity at landing, fuelmass at landing, max acceleration.
maxAcc = max(abs(A));
vLand = V(end);
FuelLeft = M(end);
