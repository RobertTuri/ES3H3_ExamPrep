% Friday Wk10 Test - 5511028
clear; 

[X, Y] = meshgrid(-3:0.1:3, -3:0.1:3);
Z = 0.25 .* X.^4 + X.^2 + Y.^2 - X.*Y - 2.*X;
figure; surf(X,Y,Z); title('Ex2: Z = 0.25 * X.^4 + X.^2 + Y.^2 - X*Y - 2*X');
shading interp; colormap("gray");

% Written answer:
% grad = [x.^3 + 2*x - y - 2 ; 2*y - x]
% hessian = [3x.^2 + 2, -1 ; -1, 2]

% Computing Gradient Descent (see notes by hand).
x_0 = -2; y_0 = 2;
x = x_0; y = y_0;
step_size = 0.05;
path = [x y]; % every point visited, for the contour plot

for k = 1:10000
    dz_dx = x.^3 + 2*x - y - 2;                 
    dz_dy = 2*y - x;                 
    x = x - step_size*dz_dx;     
    y = y - step_size*dz_dy;
    path(end+1,:) = [x y];
    if norm([dz_dx dz_dy]) < 1e-6, break; end    
end
disp("GF: Final values:"); x, y

% Plotting with colour the converged point
hold on; plot3(x, y, 0.25 * x.^4 + x.^2 + y.^2 - x*y - 2*x, 'r+', 'MarkerSize', 24);
xlabel('x'); ylabel('y'); zlabel('z'); title("Converged point");

% Contour plot with the descent path
figure; contour(X,Y,Z,20); hold on; plot(path(:,1),path(:,2),'r.-');
xlabel('x'); ylabel('y'); title('Gradient descent path');

% Using Newton:
% Or more
% generic
f = @(x,y)  0.25 * x.^4 + x.^2 + y.^2 - x*y - 2*x;
x = -2; y = 2; % initial values
path_newton = [x y];
for n = 1:20
    % grad = [x.^3 + 2*x - y ; 2*y - x]
    % hessian = [3*x.^2 + 2, -1 ; -1, 2]
    fx  = x.^3 + 2*x - y - 2;
    fy  = 2*y - x;            
    fxx = 3*x.^2 + 2;
    fyy = 2;
    fxy = -1;
    % ---- nothing below here changes ----
    g = [fx; fy];
    H = [fxx fxy; fxy fyy];
    step = H \ g;
    x = x - step(1);
    y = y - step(2);
    path_newton(end+1,:) = [x y];
    if norm(step) < 1e-6, break; end
end
fprintf('Newton: x = %.4f, y = %.4f, f = %.4f after %d iterations\n', x, y, f(x,y), n);

% Comparison
% GD needed 137 iterations, Newton needed 8. 
% Newton uses the Hessian (curvature) to size each step; GD uses a fixed eta.