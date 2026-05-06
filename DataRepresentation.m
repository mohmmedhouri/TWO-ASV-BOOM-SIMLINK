%FXSB1 = zeros(NP_simulacion,1);
%FYSB1 = zeros(NP_simulacion,1);

%FXSB2 = zeros(NP_simulacion,1);
%FYSB2 = zeros(NP_simulacion,1);


%FXT1 = TAU(:,1) +  FX1Bo;
%FXT2 = TAUA(:,1) + FX2Bo;

%FYT1 = TAU(:,2) +  FY1Bo;
%FYT2 = TAUA(:,2) + FY2Bo;


FXT1 = TAU(:,1) +  FXSB1;
FXT2 = TAUA(:,1) + FYSB1;

FYT1 = TAU(:,2) +  FXSB2;
FYT2 = TAUA(:,2) + FYSB2;

PlottingFunction(XBOOM_1,XBOOM_2,THETA_B,ABX,ABY,VBOOM_1,VBOOM_2,OMEGA_B,t_simulacion,"Boom");
PlottingFunction(X,Y,PSI,U,V,U,V,R,t_simulacion,"USV1");
PlottingFunction(XA,YA,PSIA,UA,VA,UA,VA,RA,t_simulacion,"USV2");
 
 figure
 subplot(2,1,1);
 hold on
 plot(t_simulacion,FX1)
 plot(t_simulacion,FY1)
 title("Boom Effects (Forces on USV 1 by boom)")
 legend('FX','FY')
 ylabel("forces (N)")
 xlabel("Time (s)")
 hold off
 
  
 subplot(2,1,2); 
 hold on
 plot(t_simulacion,FX2)
 plot(t_simulacion,FY2)
 title("Boom Effects (Forces on USV 2 by boom)")
 legend('FX','FY')
 ylabel("forces (N)")
 xlabel("Time (s)")
 hold off
 


 figure
 subplot(2,1,1);
 hold on
 plot(t_simulacion,FXT1)
 plot(t_simulacion,FYT1)
 title("Total (Forces on USV 1)")
 legend('FX','FY')
 ylabel("forces (N)")
 xlabel("Time (s)")
 hold off
  
 subplot(2,1,2); 
 hold on
 plot(t_simulacion,FXT2)
 plot(t_simulacion,FYT2)
 title("Total (Forces on USV 2 )")
 legend('FX','FY')
 ylabel("forces (N)")
 xlabel("Time (s)")
 hold off
 
 figure
 subplot(2,1,1);
 hold on
 plot(t_simulacion,FXSB1)
 plot(t_simulacion,FYSB1)
 title("FBODY (Forces on USV 1)")
 legend('FX','FY')
 ylabel("forces (N)")
 xlabel("Time (s)")
 hold off
  
 subplot(2,1,2); 
 hold on
 plot(t_simulacion,FXSB2)
 plot(t_simulacion,FYSB2)
 title("FBODY (Forces on USV 2 )")
 legend('FX','FY')
 ylabel("forces (N)")
 xlabel("Time (s)")
 hold off


figure;
num_points = length(XBOOM_2);
h1 = scatter([], [], 'filled');
hold on;
h2 = scatter([], [], 'filled');
h3 = scatter([], [], 'filled');
h4 = scatter([], [], 'filled');
h5 = scatter([], [], 'filled');
h6 = scatter([], [], 'filled');
h7 = scatter([], [], 'filled');

batch_size = 2000;  % adjust this value based on your requirements

for i=1:batch_size:num_points
    end_idx = min(i+batch_size-1, num_points);

    set(h1, 'XData', XBOOM_2(1:end_idx), 'YData', XBOOM_1(1:end_idx));
    set(h2, 'XData', Y(1:end_idx), 'YData', X(1:end_idx));
    set(h3, 'XData', YA(1:end_idx), 'YData', XA(1:end_idx));
    set(h4, 'XData', H_TIP(1:end_idx, 2), 'YData', H_TIP(1:end_idx, 1));
    set(h5, 'XData', L_TIP(1:end_idx, 2), 'YData', L_TIP(1:end_idx, 1));
    set(h6, 'XData', Y_P(1:end_idx), 'YData', X_P(1:end_idx));
    set(h7, 'XData', Y_PA(1:end_idx), 'YData', X_PA(1:end_idx));
    
    
    title("CoM of USVs and BOOM");
    legend('Boom', 'USV1 R', "USV2 L", "BoomTip1", "BoomTip2","Path R","Path L");
    ylabel("N");
    xlabel("E");
    
    grid on;

    pause(0.000010);  % 500 microseconds delay
end





%figure
%hold on
%scatter(XBOOM_2,XBOOM_1)
%scatter(Y,X)
%scatter(YA,XA)
%scatter(H_TIP(:,2),H_TIP(:,1))
%scatter(L_TIP(:,2),L_TIP(:,1))
%title("CoM of USVs and BOOM")
%legend('Boom','USV1',"USV2","BoomTip1","BoomTip2")
%ylabel("N")
%xlabel("E")
%grid

 figure
 subplot(2,1,1);
 hold on
 plot(t_simulacion,TAU(:,1))
 plot(t_simulacion,TAU(:,2))
 title("Total (Thust forces on USV 1)")
 legend('FTX','FTY')
 ylabel("forces (N)")
 xlabel("Time (s)")
 hold off
  
 subplot(2,1,2); 
 hold on
 plot(t_simulacion,TAUA(:,1))
 plot(t_simulacion,TAUA(:,2))
 title("Total (Thust forces on USV 2 )")
 legend('FTX','FTY')
 ylabel("forces (N)")
 xlabel("Time (s)")
 hold off
 