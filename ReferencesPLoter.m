function [outputArg1] = ReferencesPLoter(XL,YL,XE,YE,TAU1,TAU3,DXbo,DYbo,Time,TEXT)

%UNTITLED Summary of this function goes here
%   Detailed explanation goes here
outputArg1 = 0;
Tx_total = TAU1 + DXbo;
Ty_total =  DYbo;


figure
subplot(2,1,1);
hold on
plot(Time,YE)
title(TEXT+" Cross track error")
ylabel("Error (m)")
xlabel("Time (s)")
grid


subplot(2,1,2); 
hold on
plot(Time,XE)
title(TEXT+" Alone track error")
ylabel("Error (m)")
xlabel("Time (s)")
grid

figure
subplot(2,1,1);
hold on
plot(Time,DXbo)
title(TEXT+" Boom Effect")
legend("Boom Effect on Surge")
ylabel("Froce (N)")
xlabel("Time (s)")
grid


subplot(2,1,2);
plot(Time,DYbo)
legend("Boom Effect on Sway")
ylabel("Froce (N)")
xlabel("Time (s)")
grid



figure 


subplot(2,1,1);
hold on
plot(Time,Tx_total)
title(TEXT+" Total Forces")
legend("Total Force on Surge")
ylabel("Froce (N)")
xlabel("Time (s)")
grid


subplot(2,1,2);
plot(Time,Ty_total)
legend("Total Force on Sway")
ylabel("Froce (N)")
xlabel("Time (s)")
grid


hold off

end