function [outputArg1] = PlottingFunction2025(XL,YL,PsiL,AccX,AccY,VelX,VelY,Omega,Time,TEXT,ThrustF,TorqueF)

%UNTITLED Summary of this function goes here
%   Detailed explanation goes here
outputArg1 = 0;

figure
subplot(2,1,1);
hold on
plot(Time,VelX)
plot(Time,VelY)
title(TEXT+" Velocity")
legend(TEXT+' Surge',TEXT+' Sway')
ylabel("linear velocity (m/s)")
xlabel("Time (s)")
grid


subplot(2,1,2); 
hold on
plot(Time,AccX)
plot(Time,AccY)
title(TEXT+" Acceleration")
legend(TEXT+' Surge acc',TEXT+' Sway acc')
ylabel("linear acceleration (m/s^2)")
xlabel("Time (s)")
grid

figure
subplot(2,1,1);
hold on
plot(Time,PsiL)
title(TEXT+" Heading")
ylabel("Angle (rad)")
xlabel("Time (s)")
grid



subplot(2,1,2); 
plot(Time,Omega)
title(TEXT+" Omega")
ylabel("Omega (rad/s)")
xlabel("Time (s)")
grid


%figure
%scatter(YL,XL)
%title(TEXT+ " Center of mass location in earth frame")
%ylabel("N")
%xlabel("E")
%grid


figure
subplot(2,1,1);
hold on
plot(Time,ThrustF)
title(TEXT+" Trust")
ylabel("Trust (N)")
xlabel("Time (s)")
grid



subplot(2,1,2); 
plot(Time,TorqueF)
title(TEXT+" Torque")
ylabel("Torque (N.m)")
xlabel("Time (s)")
grid


hold off

end