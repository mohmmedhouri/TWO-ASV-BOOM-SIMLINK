close all 

ShipLeft = [X,Y];
PSI;% Left ship Orintation
X_P;
X_PA;

Y_P;
Y_PA;

ShipRight = [XA,YA];
PSIA; % Right ship Orintation



   %h_t = 0.14; w_t=0.09; % triangle parameters
   %
   %x1 = xs(1); y1 = xs(2); th1 = xs(3);
   %x1_tri = [ x1+h_t*cos(th1), x1+(w_t/2)*cos((pi/2)-th1), x1-(w_t/2)*cos((pi/2)-th1)];%,x1+(h_t/3)*cos(th1)];
   %y1_tri = [ y1+h_t*sin(th1), y1-(w_t/2)*sin((pi/2)-th1), y1+(w_t/2)*sin((pi/2)-th1)];%,y1+(h_t/3)*sin(th1)];
   %fill(x1_tri, y1_tri, 'g'); % plot reference state
%
vidObj = VideoWriter('boom_simulation.mp4', 'MPEG-4');
vidObj.FrameRate = 15;   % 15 fps
open(vidObj);

fig = figure();
 
  for i =1: size(ShipLeft,1)  
  if mod(i, 2000) == 0
            
   visualize_boom(CENTERS(:,:,i), ShipLeft(i,:),PSI(i), ShipRight(i,:),PSIA(i), X_P(i),Y_P(i),X_PA(i),Y_PA(i),i*h);
  drawnow;
  frame = getframe(fig);
  writeVideo(vidObj, frame);

  end
 end

 close(vidObj);
PlottingFunction2025(X,Y,PSI,U_DOT,V_DOTA,U,V,R,t_simulacion,"BOAT Right",TAU_1,TAU_3);

ReferencesPLoter(X,Y,X_E ,Y_E,TAU_1,TAU_3,FX1BO,FY1BO,t_simulacion,"Right boat");


figure
scatter(Y,X,"r.")
hold on
plot(Y_P ,X_P,"k--");
legend("Right Boat trajectory","Path")
grid on
xlabel("E")
ylabel("N")
title("Right boat Trajectory")
hold off

figure (name ="left boat")
figure
scatter(YA,XA,".")
hold on
plot(Y_PA ,X_PA,"k--");
legend("Left Boat trajectory","Path")
grid on
xlabel("E")
ylabel("N")
title("Left boat Trajectory")
hold off




PlottingFunction2025(XA,YA,PSIA,U_DOTA,V_DOTA,UA,VA,RA,t_simulacion,"BOAT Left",TAU_1A,TAU_3A);
ReferencesPLoter(XA,YA,X_EA ,Y_EA,TAU_1A,TAU_3A,FX2BO,FY2BO,t_simulacion,"Left boat");

figure ()
scatter(YA,XA,".")
hold on
plot(Y_PA ,X_PA,"k--");
legend("Left Boat trajectory","Path")
grid on
xlabel("E")
ylabel("N")
title("Left boat Trajectory")
hold off

figure ()
grid
hold on
plot(Y,X,'LineWidth',2)
plot(YA,XA,'LineWidth',2)
plot(Y_PA ,X_PA,"k--")
plot(Y_P ,X_P,"k--")
legend("R Boat trajectory","L Boat trajectory","L Boat Path","R Boat Path")
xlabel("E")
ylabel("N")








function visualize_boom(centers, left_ship,PSI, right_ship,PSIA,X_P,Y_P,X_PA,Y_PA, t)
    % Visualize boom state

    clf;
    hold on;




    % Plot boom links
    plot(centers(2,:), centers(1,:), 'o-', 'LineWidth', 2, 'MarkerSize', 8);
    
    % Plot ships
    %plot(left_ship(2), left_ship(1), 's', 'MarkerSize', 15, 'MarkerFaceColor', 'r');
    %plot(right_ship(2), right_ship(1), 's', 'MarkerSize', 15, 'MarkerFaceColor', 'b');
    hT_t = 3; wT_t=1.5; % triangle parameters
    
    
    x1 = left_ship(2); y1 = left_ship(1); th1 = PSI;
    x1_tri = [ x1+hT_t*sin(th1), x1+(wT_t/2)*sin((pi/2)-th1), x1-(wT_t/2)*sin((pi/2)-th1)];%,x1+(h_t/3)*cos(th1)];
    y1_tri = [ y1+hT_t*cos(th1), y1-(wT_t/2)*cos((pi/2)-th1), y1+(wT_t/2)*cos((pi/2)-th1)];%,y1+(h_t/3)*sin(th1)];
    fill(x1_tri, y1_tri, 'r')


    x2 = right_ship(2); y2 = right_ship(1); th2 = PSIA;
    x2_tri = [ x2+hT_t*sin(th2), x2+(wT_t/2)*sin((pi/2)-th2), x2-(wT_t/2)*sin((pi/2)-th2)];%,x1+(h_t/3)*cos(th1)];
    y2_tri = [ y2+hT_t*cos(th2), y2-(wT_t/2)*cos((pi/2)-th2), y2+(wT_t/2)*cos((pi/2)-th2)];%,y1+(h_t/3)*sin(th1)];
    fill(x2_tri, y2_tri, 'g')
    
    
    % Plot cables
    left_joint = centers(:,1) - (centers(:,2) - centers(:,1)) * 0.5;
    right_joint = centers(:,end) + (centers(:,end) - centers(:,end-1)) * 0.5;
    
    plot([left_ship(2), left_joint(2)], [left_ship(1), left_joint(1)], 'r--');
    plot([right_ship(2), right_joint(2)], [right_ship(1), right_joint(1)], 'g--');

    plot(Y_P ,X_P,   'square', 'LineWidth', 6, 'MarkerSize', 15,'color',[0 0 0]);
    %legend("Target LEFT")
    plot(Y_PA , X_PA, 'diamond', 'LineWidth', 6, 'MarkerSize', 15,'color',[0 0 0]);
    legend("boom","right boat","left boat","towing robe R","towing robe L","D_p right boat","D_p left boat")

    
    % Format plot
    title(sprintf('Setup movememnts at t = %.2f s', t));
    xlabel('E Position (m)');
    ylabel('N Position (m)');
    axis equal;
    grid on;
    
    % Set consistent view
   % xmin = min([centers(2,:), left_ship(2), right_ship(2)]) - 1;
   % xmax = max([centers(2,:), left_ship(2), right_ship(2)]) + 1;
   % ymin = min([centers(1,:), left_ship(1), right_ship(1)]) - 1;
   % ymax = max([centers(1,:), left_ship(1), right_ship(1)]) + 1;
   % axis([xmin xmax ymin ymax]);
    
    %drawnow;
end


