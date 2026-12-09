
% Friday Wk10 Mock Test - 5511028
clear; close all;
% a)
x = -5:0.1:5;
f_x = 0.1*x.^4 + x.^2 - 2 * x;
figure; plot(x, f_x); xlabel('x'); ylabel('f(x)'); title('f(x) = 0.1x^4 + x^2 - 2x');

% b)
f_x_dash = 0.4*x.^3 + 2*x - 2;
f_x_dash2 = 1.2 * x.^2 + 2;

% c)
% Minimising Using Matlab:
x_0 = 3
x_gd = x_0;
step_size = 0.1;
for k = 1:10000
    dy_dx = 0.4*x_gd.^3 + 2*x_gd - 2; % recompute the gradient at the NEW x every iteration
    if abs(dy_dx) < 10.^-6
        break
    end
    x_gd = x_gd - step_size*dy_dx;
end
disp("Converged value"); x_gd
fprintf('GD iterations: %d\n', k);
xplot = -2:0.1:5; % Gives a buffer
y = 0.1*xplot.^4 + xplot.^2 - 2 * xplot;
figure; plot(xplot,y);

% Plotting with colour the converged point
f_x_gd = 0.1*x_gd.^4 + x_gd.^2 - 2 * x_gd;
hold on; plot(x_gd, f_x_gd, 'r+', 'MarkerSize', 24);
xlabel('x'); ylabel('y'); title('Gradient descent minimum');

% Part d)
% Polynomial Function Newton
clear;
x_0 = -2; % Random arbitrary start point.
x = x_0;
%
% y = 0.1x^4 + x^2 - 2x
for n = 1:8
    f_x_dash = 0.4*x.^3 + 2*x - 2;
    f_x_dash2 = 1.2 * x.^2 + 2;
    x = x - (f_x_dash/f_x_dash2)
    % Can even add a logic to say if it's the same as last break and count
    % the iteration number
end
disp("Final value:"); x
xplot = -2:0.1:5;
figure; plot(xplot, 0.1*xplot.^4 + xplot.^2 - 2*xplot); hold on;
plot(x, 0.1*x^4 + x^2 - 2*x, 'r*', 'MarkerSize', 12);
xlabel('x'); ylabel('y'); title("Newton's method minimum"); legend('f(x)','Newton x');

% Part e) eta = 0.6 for 5 iterations
x_e = 3;
for k = 1:5
    x_e = x_e - 0.6*(0.4*x_e^3 + 2*x_e - 2);
    fprintf('eta = 0.6, iteration %d: x = %.3g\n', k, x_e);
end
% Written: (your answer)
