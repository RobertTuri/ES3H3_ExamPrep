% Friday Wk10 Test - 5511028
% Linear Regression by gradient descent (was extension somewhere)
clear;

% Using y = ax + b...
x = [-5:0.1:5]';
noise = normrnd(0,1,size(x));

a_true = 1.5;
b_true = -2;
y = a_true*x + b_true + noise;
figure; plot(x,y,'r+')

% Initial Value Guesses
a = 0
b = 0

A = [x ones(size(x))];
w = A \ y

step_size = 0.05;
% r = residuals (actual y minus predicted y) for the current a and b
for k = 1:500
    r = y - (a*x + b);
    dE_da = -2*mean(x.*r); % You can either divide this by length(x) or have tiny step_size
    dE_db = -2*mean(r);
    E(k) = mean(r.^2);

    % Finding new paramss
    a = a - step_size*dE_da;
    b = b - step_size*dE_db;
end
display("Gradient descent:"); a, b

figure; plot(E); xlabel('iteration'); ylabel('E'); title('Cost against iteration');
fprintf('backslash: a = %.4f, b = %.4f\n', w);
fprintf('GD:        a = %.4f, b = %.4f\n', a, b);
% Both give the same a and b to 4 d.p., so GD has converged.

% Written Answer: % Neural networks / logistic 
% regression: no closed-form solution, so you can't solve in one step like A\y.