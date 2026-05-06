%% Plot all quadratic path variants
close all; clear; clc;

% Define parameter range
w = linspace(0, 100, 100);  % w from 0 to 10

% Create figure with subplots
figure('Position', [100, 100, 1200, 800]);

%% 1. General Quadratic Parametric Path
subplot(2, 3, 1);
hold on; grid on;

% Coefficients
a_x = 0.1; b_x = 2; c_x = 0;
a_y = 0.1; b_y = 3; c_y = 5;

x_p1 = w;
y_p1 = a_y * w.^2 + b_y * w + c_y;

% Plot trajectory
plot(x_p1, y_p1, 'b-', 'LineWidth', 2);

% Plot arrows for orientation
for i = 1:10:length(w)
    dx = 2*a_x * w(i) + b_x;
    dy = 2*a_y * w(i) + b_y;
    phi = atan2(dy, dx);
    quiver(x_p1(i), y_p1(i), 0.5*cos(phi), 0.5*sin(phi), 'r', 'LineWidth', 1, 'MaxHeadSize', 1);
end

title('1. General Quadratic Parametric');
xlabel('x'); ylabel('y');
axis equal;


%% 2. Parabolic Path (y = ax^2 + bx + c)
subplot(2, 3, 2);
hold on; grid on;

a = 0.01; b = 0.01; c = 0;
x_p2 = w;
y_p2 = a * w.^2 + b * w + c;

plot(x_p2, y_p2, 'g-', 'LineWidth', 2);

% Plot arrows for orientation
for i = 1:10:length(w)
    dy = 2*a*w(i) + b;
    phi = atan2(dy, 1);
    quiver(x_p2(i), y_p2(i), 0.5*cos(phi), 0.5*sin(phi), 'r', 'LineWidth', 1, 'MaxHeadSize', 1);
end

title('2. Parabolic Path (y = ax^2)');
xlabel('x'); ylabel('y');
axis equal;

%% 3. Circular Arc Approximation
subplot(2, 3, 3);
hold on; grid on;

R = 5;  % Radius
theta_0 = 0;
theta_f = pi/2;  % 90 degree turn

% Exact circular arc
w_norm = w / max(w);  % Normalize w to [0,1]
theta = theta_0 + w_norm * (theta_f - theta_0);
x_exact = R * cos(theta);
y_exact = R * sin(theta);

% Quadratic approximation
x_p3 = R * (1 - (w_norm*(theta_f - theta_0)).^2/2);
y_p3 = R * (w_norm*(theta_f - theta_0));

plot(x_exact, y_exact, 'k--', 'LineWidth', 1);
plot(x_p3, y_p3, 'm-', 'LineWidth', 2);

% Plot arrows
for i = 1:15:length(w)
    dx = -R * w_norm(i) * (theta_f - theta_0)^2;
    dy = R * (theta_f - theta_0);
    phi = atan2(dy, dx);
    quiver(x_p3(i), y_p3(i), 0.5*cos(phi), 0.5*sin(phi), 'r', 'LineWidth', 1, 'MaxHeadSize', 1);
end

title('3. Circular Arc Approximation');
xlabel('x'); ylabel('y');
axis equal;


%% 4. Lane Change Maneuver
subplot(2, 3, 4);
hold on; grid on;

lane_width = 3.5;
change_length = 50;

x_p4 = change_length * w / max(w);  % Normalize w to [0,1]
y_p4 = lane_width * (w / max(w)).^2;

plot(x_p4, y_p4, 'c-', 'LineWidth', 2);

% Plot start and end lanes
plot([0, change_length], [0, 0], 'k--', 'LineWidth', 0.5);
plot([0, change_length], [lane_width, lane_width], 'k--', 'LineWidth', 0.5);

% Plot arrows
for i = 1:10:length(w)
    dx = change_length / max(w);
    dy = 2 * lane_width * (w(i) / max(w)^2);
    phi = atan2(dy, dx);
    quiver(x_p4(i), y_p4(i), 0.5*cos(phi), 0.5*sin(phi), 'r', 'LineWidth', 1, 'MaxHeadSize', 1);
end

title('4. Lane Change Maneuver');
xlabel('x (m)'); ylabel('y (m)');
legend('Path', 'Original Lane', 'Target Lane');

%% 5. Obstacle Avoidance Path
subplot(2, 3, 5);
hold on; grid on;

x_obs = 30;
y_obs = 0;
avoid_distance = 2;

x_p5 = w * 50 / max(w);  % Scale to 0-50
y_p5 = zeros(size(w));

for i = 1:length(x_p5)
    if x_p5(i) < x_obs - 10
        % Before obstacle
        y_p5(i) = 0;
    elseif x_p5(i) > x_obs + 10
        % After obstacle
        y_p5(i) = 0;
    else
        % Avoidance maneuver
        x_offset = x_p5(i) - x_obs;
        y_p5(i) = avoid_distance * (1 - (x_offset/10)^2);
    end
end

plot(x_p5, y_p5, 'r-', 'LineWidth', 2);

% Plot obstacle
rectangle('Position', [x_obs-1, -1, 2, 2], 'FaceColor', [1 0.5 0.5], 'EdgeColor', 'r');

% Plot arrows
for i = 1:10:length(w)
    if x_p5(i) < x_obs - 10 || x_p5(i) > x_obs + 10
        phi = 0;
    else
        x_offset = x_p5(i) - x_obs;
        dy = -2 * avoid_distance * (x_offset/100);
        phi = atan2(dy, 1);
    end
    quiver(x_p5(i), y_p5(i), 0.5*cos(phi), 0.5*sin(phi), 'b', 'LineWidth', 1, 'MaxHeadSize', 1);
end

title('5. Obstacle Avoidance');
xlabel('x'); ylabel('y');
axis equal;

%% 6. Comparison of All Paths
subplot(2, 3, 6);
hold on; grid on;

% Plot all paths together for comparison
plot(x_p1, y_p1, 'b-', 'LineWidth', 2);
plot(x_p2, y_p2, 'g-', 'LineWidth', 2);
plot(x_p3, y_p3, 'm-', 'LineWidth', 2);
plot(x_p4, y_p4, 'c-', 'LineWidth', 2);
plot(x_p5, y_p5, 'r-', 'LineWidth', 2);

title('6. All Quadratic Paths Comparison');
xlabel('x'); ylabel('y');
legend('General Quadratic', 'Parabolic', 'Circular Approx', 'Lane Change', 'Obstacle Avoidance');
axis equal;

% Add overall title
sgtitle('Quadratic Path Variants with Parameter w', 'FontSize', 14, 'FontWeight', 'bold');

%% Plot path derivatives and curvature
figure('Position', [100, 100, 1200, 600]);

% Derivatives for General Quadratic
dx1_dw = 2*a_x * w + b_x;
dy1_dw = 2*a_y * w + b_y;
phi1 = atan2(dy1_dw, dx1_dw);
d2x1_dw2 = 2*a_x;
d2y1_dw2 = 2*a_y;
curvature1 = (dx1_dw .* d2y1_dw2 - dy1_dw .* d2x1_dw2) ./ (dx1_dw.^2 + dy1_dw.^2).^(3/2);

subplot(2, 3, 1);
plot(w, phi1, 'b-', 'LineWidth', 2);
grid on;
title('1. Orientation φ(w) - General');
xlabel('w'); ylabel('φ (rad)');

subplot(2, 3, 2);
plot(w, curvature1, 'b-', 'LineWidth', 2);
grid on;
title('1. Curvature κ(w) - General');
xlabel('w'); ylabel('κ (1/m)');

% Derivatives for Parabolic
dx2_dw = ones(size(w));
dy2_dw = 2*a*w + b;
phi2 = atan2(dy2_dw, dx2_dw);
curvature2 = (2*a) ./ (1 + (2*a*w + b).^2).^(3/2);

subplot(2, 3, 3);
plot(w, phi2, 'g-', 'LineWidth', 2);
grid on;
title('2. Orientation φ(w) - Parabolic');
xlabel('w'); ylabel('φ (rad)');

subplot(2, 3, 4);
plot(w, curvature2, 'g-', 'LineWidth', 2);
grid on;
title('2. Curvature κ(w) - Parabolic');
xlabel('w'); ylabel('κ (1/m)');

% Derivatives for Lane Change
w_norm = w / max(w);
phi4 = atan2(2 * lane_width * w_norm / max(w), change_length / max(w));
curvature4 = (2*lane_width/(max(w)^2)) ./ (1 + (2*lane_width*w_norm/(max(w))).^2).^(3/2);

subplot(2, 3, 5);
plot(w, phi4, 'c-', 'LineWidth', 2);
grid on;
title('4. Orientation φ(w) - Lane Change');
xlabel('w'); ylabel('φ (rad)');

subplot(2, 3, 6);
plot(w, curvature4, 'c-', 'LineWidth', 2);
grid on;
title('4. Curvature κ(w) - Lane Change');
xlabel('w'); ylabel('κ (1/m)');

sgtitle('Path Derivatives and Curvature Analysis', 'FontSize', 14, 'FontWeight', 'bold');

%% Animation of path following
figure('Position', [100, 100, 800, 600]);
hold on; grid on;

% Choose one path to animate (Parabolic)
a_anim = 0.03;
x_path = w;
y_path = a_anim * w.^2;

plot(x_path, y_path, 'b-', 'LineWidth', 2);

% Simulate vehicle following the path
for i = 1:10:length(w)
    % Vehicle position (with some error for realism)
    x_veh = x_path(i) + 0.1*randn();
    y_veh = y_path(i) + 0.1*randn();
    
    % Path orientation at this w
    phi = atan2(2*a_anim*w(i), 1);
    
    % Plot vehicle
    plot(x_veh, y_veh, 'ro', 'MarkerSize', 8, 'MarkerFaceColor', 'r');
    
    % Plot vehicle orientation
    quiver(x_veh, y_veh, 0.5*cos(phi), 0.5*sin(phi), 'r', 'LineWidth', 2, 'MaxHeadSize', 1);
    
    % Plot error to path
    plot([x_veh, x_path(i)], [y_veh, y_path(i)], 'k--', 'LineWidth', 1);
    
    xlim([min(x_path), max(x_path)]);
    ylim([min(y_path), max(y_path)]);
    title('Path Following Animation');
    xlabel('x'); ylabel('y');
    
    drawnow;
    pause(0.05);
    
    % Clear for next frame (except path)
    if i < length(w)-10
        cla;
        plot(x_path, y_path, 'b-', 'LineWidth', 2);
    end
end

disp('All plots generated successfully!');