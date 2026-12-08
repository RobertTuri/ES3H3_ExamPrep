% Re-attempt from Monday:
x_0 = -5;
y_0 = -5;
x = x_0;
y = y_0;

[X, Y] = meshgrid(-10:10, -10:10);
Z = 10 - exp(-X.^2 -Y.^2) + 0.01*(X.^2 + Y.^2);
figure; surf(X,Y,Z); title('Z = 10 - exp(-X.^2 -Y.^2) + 0.01*(X.^2 + Y.^2)');
shading interp; colormap("gray");

step_size = 0.1;

for k = 1:10000
    e   = exp(-x^2 - y^2); % this logic plays because exps repeat themselves
    fx  = 2*x*e + 0.02*x;
    fy  = 2*y*e + 0.02*y;                 
    x = x - step_size*fx;     
    y = y - step_size*fy;   
end
disp("Gradient Descent Final values:"); x, y

% EDIT 1: the function (dots so it works on grids) and the start point
f = @(x,y) 10 - exp(-x.^2 - y.^2) + 0.01*(x.^2 + y.^2);
x = -5; y = -5;

path_newton = [x y];
for n = 1:20
    % EDIT 2: derivatives by hand, written with plain x and y
    e   = exp(-x^2 - y^2); % this logic plays because exps repeat themselves
    fx  = 2*x*e + 0.02*x;
    fy  = 2*y*e + 0.02*y;
    fxx = e*(2 - 4*x^2) + 0.02;
    fyy = e*(2 - 4*y^2) + 0.02;
    fxy = -4*x*y*e;
    % ---- nothing below here changes ----
    g = [fx; fy];
    H = [fxx fxy; fxy fyy];
    step = H \ g;
    x = x - step(1);
    y = y - step(2);
    path_newton(end+1,:) = [x y];
    if norm(step) < 1e-10, break; end
end
fprintf('Newton: x = %.4f, y = %.4f, f = %.4f after %d iterations\n', x, y, f(x,y), n);

% contour plot with the Newton path
[X, Y] = meshgrid(-6:0.1:6, -6:0.1:6);
figure; contour(X, Y, f(X,Y), 30); hold on;
plot(path_newton(:,1), path_newton(:,2), 'r.-');
plot(x, y, 'k*', 'MarkerSize', 12);
xlabel('x'); ylabel('y'); title("Newton's method path"); legend('f(x,y)','Newton steps','minimum');

