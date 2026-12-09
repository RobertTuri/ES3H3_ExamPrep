% Friday Wk10 Test - 5511028
xplot = -3:0.01:3;
yplot = 0.25.*xplot.^4 - 2.*xplot.^2 + xplot;
figure; plot(xplot,yplot); title("y = 0.25.*x.^4 - 2.*x.^2 + x"); hold on;

% Run 1
x_0 = 1
x = x_0;
step_size = 0.05;               
for k = 1:1000
    dy_dx = x.^3 - 4 .* x + 1;
    if abs(dy_dx) < 1e-6, break; end % stop once the gradient is ~0       
    x = x - step_size*dy_dx;       
end
display("Converged value"); x
fprintf('iterations: %d\n', k);                     
y = 0.25.*x.^4 - 2.*x.^2 + x
plot(x,y, "r*", "MarkerSize",24);

% Run 2
x_0 = -1 
x = x_0;
step_size = 0.05;               
for k = 1:1000
    dy_dx = x.^3 - 4 .* x + 1;
    if abs(dy_dx) < 1e-6, break; end % stop once the gradient is ~0       
    x = x - step_size*dy_dx;       
end
display("Converged value"); x
y = 0.25.*x.^4 - 2.*x.^2 + x
fprintf('iterations: %d\n', k);                       
y = 0.25.*x.^4 - 2.*x.^2 + x;
plot(x,y, "g*", "MarkerSize",24);

% Newton's Method:
% Polynomial Function
clear;
x_0 = -3; % Random arbitrary start point.
x = x_0;

for n = 1:10
    dy_dx = x.^3 - 4.*x + 1;
    d2y_dx2 = 3*x.^2 - 4;
    step = dy_dx/d2y_dx2;
    x = x - step
    if abs(step) < 1e-10, break; end
end
disp("Final value:"); x
xplot = -3:0.01:3;
figure; plot(xplot, 0.25.*xplot.^4 - 2.*xplot.^2 + xplot); hold on;
plot(x, 0.25.*x.^4 - 2.*x.^2 + x, 'r*', 'MarkerSize', 12);
xlabel('x'); ylabel('y'); title("C: Newton's method minimum");

%d 
x_0 = 0.5; % Random arbitrary start point.
x = x_0;

for n = 1:10
    dy_dx = x.^3 - 4.*x + 1;
    d2y_dx2 = 3*x.^2 - 4;
    step = dy_dx/d2y_dx2;
    x = x - step
    if abs(step) < 1e-10, break; end
end
disp("Final value:"); x
xplot = -3:0.01:3;
figure; plot(xplot, 0.25.*xplot.^4 - 2.*xplot.^2 + xplot); hold on;
plot(x, 0.25.*x.^4 - 2.*x.^2 + x, 'r*', 'MarkerSize', 12);
xlabel('x'); ylabel('y'); title("D: Newton's method minimum");

% Written answer: Gradient descent finds the local minimum and is very
% dependant on start point as it never goes back up like other methods (SA
% or rolling ball, etc.). It finds the local minimum and converges so 2
% minimums which is what we have for this function requires some trial and
% error.

% Newton method on the other hand can fail if the hessian isn't a constant
% then it means it's an indefinite saddle point and may not converge.

% Re-written:
% d) From x = 0.5, f''(0.5) = 3(0.5)^2 - 4 < 0, so Newton converges to the local
% MAXIMUM at x = 0.254 (Newton only solves f'(x) = 0; check f'' > 0 at the answer).
% GD only moves downhill, so it stops in the minimum on its side of the hump:
% from x = 1 the local minimum x = 1.861 (y = -2.067), from x = -1 the global
% minimum x = -2.115 (y = -6.059).

