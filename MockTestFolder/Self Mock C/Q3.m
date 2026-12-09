% Friday Wk10 Test - 5511028
clear;
[X, Y] = meshgrid(-4:4, -4:4);
e = exp(-((X-1).^2 + Y.^2)./2)
Z = 6 - 3*e + 0.05*(X.^2 + Y.^2);
figure; surf(X,Y,Z); title('Q3'); xlabel("x"); ylabel("y");
shading interp; colormap("gray");

% Computing Gradient Descent (see notes by hand).
x_0 = -2; y_0 = 2;
x = x_0; y = y_0;
step_size = 0.1;
path = [x y]; % every point visited, for the contour plot

% Ensure e is computed within the for loop
for k = 1:100000
    % Should've done differentiation practice... come back
    e = exp(-((x-1).^2 + y.^2)./2);
    dz_dx = 3 .* (x-1) .* e + 0.1*x;                 
    dz_dy = 3 .* (y) .* e + 0.1*y;                 
    x = x - step_size*dz_dx;     
    y = y - step_size*dz_dy;
    path(end+1,:) = [x y];
    %if norm([dz_dx dz_dy]) < 1e-9, break; end    
end
disp("Final values:"); x, y
% Minimum of 1,0 not found this way

% Test
% EDIT 1: the function (dots so it works on grids) and the start point
f = @(x,y) 6 - 3.*exp(-(x.^2 - y.^2)./2) + 0.05*(x.^2 + y.^2);
x = 0.5; y = -0.5; % initial values
path_newton = [x y];
for n = 1:100
    % EDIT 2: derivatives by hand, written with plain x and y
    e   = exp(-((x-1).^2 + y.^2)./2);

    % FROM HERE
    fx  = 3 .* (x-1) .* e + 0.1*x;
    fy  = 3 .* (y) .* e + 0.1*y;

    fxx = -3.*e.*(x-1).^2 + 3.*e + 0.1;
    fyy = -3.*e.*(y).^2 + 3.*e + 0.1; 

    fxy = -3.*(x-1).*y.*e;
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

% d
f = @(x,y) 6 - 3.*exp(-((x-1).^2 + y.^2)./2) + 0.05*(x.^2 + y.^2);
x = 2; y = -2; % initial values
path_newton = [x y];
for n = 1:5
    % EDIT 2: derivatives by hand, written with plain x and y
    e   = exp(-((x-1).^2 + y.^2)./2);

    fx  = 3 .* (x-1) .* e + 0.1*x;
    fy  = 3 .* (y) .* e + 0.1*y;

    fxx = -3.*e.*(x-1).^2 + 3.*e + 0.1;
    fyy = -3.*e.*(y).^2 + 3.*e + 0.1; 

    fxy = -3.*(x-1).*y.*e;
    % ---- nothing below here changes ----
    % Is it a minimum (f″ > 0, eig(H) > 0)?
    g = [fx; fy];
    H = [fxx fxy; fxy fyy];
    eig(H)
    step = H \ g;
    x = x - step(1);
    y = y - step(2);
    path_newton(end+1,:) = [x y];
    if norm(step) < 1e-10, break; end
end
fprintf('Newton: x = %.4f, y = %.4f, f = %.4f after %d iterations\n', x, y, f(x,y), n);

% Re-worked answer
% d) At (-2,2) the exp term is ~0, so the curvature is tiny (small eigenvalues):
% Newton divides by it and jumps far away, landing where H has a negative
% eigenvalue (not positive definite), so it heads for a saddle/max, not the minimum.



