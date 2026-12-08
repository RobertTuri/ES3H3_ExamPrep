% Friday Week 7 Mock - 5511028
% Q2
clear;

% Gradient Descent
x = -3; % Starting value
step_size = 0.2;
for k = 1:10000
    dy_dx = 2*x - 2*sin(x);
    if abs(dy_dx) < 1e-6, break; end % stop once the gradient is ~0
    x = x - step_size*dy_dx;
end
display("Converged value using Gradient Descent"); x % Should converge to 0
fprintf('GD iterations: %d\n', k);
% The minimum at x = 0 is very flat (d2y/dx2 = 0 there), so GD crawls: after the
% 10000-step cap x is about -0.027. That is the function, not a bug in the code.

% Sanity check plot to confirm
xplot = -5:0.1:5;
y = 2*cos(xplot) + xplot.^2;
figure; plot(xplot,y); hold on; plot(x, 2*cos(x) + x^2, 'r*', 'MarkerSize', 12);
xlabel('x'); ylabel('y'); title('Gradient descent minimum of y = 2cos(x) + x^2'); legend('y','GD x');

% Newton Method
clear;
x = -2; % Starting value
for n = 1:100
    dy_dx = 2*x - 2*sin(x);
    if abs(dy_dx) < 1e-10, break; end
    d2y_dx2 = 2 - 2*cos(x); % second derivative d2y/dx2
    x = x - (dy_dx/d2y_dx2);
end
disp("Final value using Newton Method:"); x
fprintf('Newton iterations: %d\n', n);
xplot = -5:0.1:5;
figure; plot(xplot, 2*cos(xplot) + xplot.^2); hold on;
plot(x, 2*cos(x) + x^2, 'r*', 'MarkerSize', 12);
xlabel('x'); ylabel('y'); title("Newton's method minimum"); legend('y = 2cos(x) + x^2','Newton x');
% Note: d2y/dx2 = 2 - 2cos(x) is 0 at the minimum x = 0, so Newton only creeps in
% (x shrinks by about 2/3 per step) instead of converging quadratically.
