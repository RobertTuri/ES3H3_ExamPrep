%a)
x = -2.5:0.01:2.5;
y = x.^4 - 4.*x.^2 + x;
figure; plot(x,y); xlabel("x"); ylabel("y"); title("y = x.^4 - 4.*x.^2 + x");

%b)
% Written Answer 
% f' = 4*x.^3 - 8*x +1
% f'' = 12*x.^2 - 8

%c)
x_0 = 2;
x = x_0;
step_size = 0.01;
for k = 1:1000
    dy_dx =  4*x.^3 - 8*x +1; % Done by hand in worked example of notes
    if abs(dy_dx) < 1e-6, break; end       
    x = x - step_size*dy_dx;       
end
display("Converged value 2:"); x, y = x.^4 - 4.*x.^2 + x
fprintf('iterations: %d\n', k);

%
x_0 = -2;
x = x_0;
step_size = 0.01;
for k = 1:1000
    dy_dx =  4*x.^3 - 8*x +1; % Done by hand in worked example of notes
    if abs(dy_dx) < 1e-6, break; end       
    x = x - step_size*dy_dx;       
end
display("Converged value -2:"); x, y = x.^4 - 4.*x.^2 + x
fprintf('iterations: %d\n', k);

%
x_0 = 0.5;
x = x_0;
step_size = 0.01;
for k = 1:1000
    dy_dx =  4*x.^3 - 8*x +1; % Done by hand in worked example of notes
    if abs(dy_dx) < 1e-6, break; end       
    x = x - step_size*dy_dx;       
end
display("Converged value 0.5:"); x, y = x.^4 - 4.*x.^2 + x
fprintf('iterations: %d\n', k);

%d) Not doing for the same 3 starts since I can just do by hand:
% Newton
x_0 = 2; % Random arbitrary start point.
x = x_0;
for n = 1:8
    dy_dx = 4*x.^3 - 8*x +1;
    d2y_dx2 = 12*x.^2 - 8;
    step = dy_dx/d2y_dx2;
    x = x - step;
    if abs(step) < 1e-10, break; end
end
display("Converged value Newton::"); x, y = x.^4 - 4.*x.^2 + x, d2y_dx2
fprintf('iterations: %d\n', n);

% Written:
% Global Minimum
%{
x =

   -1.4730


y =

   -5.4442 
%}

