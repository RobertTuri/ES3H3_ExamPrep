% Written:
% f = (1-x).^2 + 5 .* (y - x.^2).^2 
% with x_0 = -1 ; y_0 = 1 ...
% fx = -2.*(1-x) - 20.*x.*(y - x.^2)
% fxx = 2 + 60 .* x.^2 - 20.*y
% fy = 10.*(y - x.^2)
% fyy = 10
% fxy=fyx = -20.*x 

%b) Gradient Descent.
% Computing Gradient Descent (see notes by hand).
x_0 = -1; y_0 = 1;
x = x_0; y = y_0;
step_size = 0.02;
path = [x y]; % every point visited, for the contour plot

for k = 1:100000
    dz_dx = -2.*(1-x) - 20.*x.*(y - x.^2);                 
    dz_dy = 10.*(y - x.^2);                 
    x = x - step_size*dz_dx;     
    y = y - step_size*dz_dy;
    path(end+1,:) = [x y];
    it_count = k;
    if norm([dz_dx dz_dy]) < 1e-6, break; end    
end
disp("Final values part b):"); x, y, f = (1-x).^2 + 5 .* (y - x.^2).^2, it_count 


%c) Newton Method#
x = -1; y = 1; % initial values
path_newton = [x y];
for n = 1:10
    % EDIT 2: derivatives by hand, written with plain x and y
    fx = -2.*(1-x) - 20.*x.*(y - x.^2);
    fxx = 2 + 60 .* x.^2 - 20.*y;
    fy = 10.*(y - x.^2);
    fyy = 10;
    fxy = -20.*x;

    % ---- nothing below here changes ----
    g = [fx; fy];
    H = [fxx fxy; fxy fyy];
    step = H \ g;
    x = x - step(1);
    y = y - step(2);
    path_newton(end+1,:) = [x y];
    it_count = n;
    if norm(step) < 1e-9, break; end
end
disp("Final values part c):"); x, y, f = (1-x).^2 + 5 .* (y - x.^2).^2, it_count 

%d) contour plot with the Newton path
f = @(x,y) (1-x).^2 + 5 .* (y - x.^2).^2
[X, Y] = meshgrid(-6:0.1:6, -6:0.1:6);
figure; contour(X, Y, f(X,Y), logspace(-2, 2, 30)); hold on;
plot(path_newton(:,1), path_newton(:,2), 'r.-');
plot(x, y, 'k*', 'MarkerSize', 12);
xlabel('x'); ylabel('y'); title("Newton's method path"); legend('f(x,y)','Newton steps','minimum');

% Written answer: Gradient descent is very slow because the step size is
% very tiny as well as the fact that it must level off by increasing z and
% the gradient of this levels off so it's 2 very small numbers slowly
% chipping away.