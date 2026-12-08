
% Friday Wk10 Test - 5511028
load("ES3H3_MockC_Q1.mat");

figure; plot(x, y, 'r+'); title("X against Y (Training Set)");
xlabel("x"); ylabel("y");

%c)
% Finding a,b,c in y = ax^2 + bx + c
A = [sin(x), x, ones(size(x))]; % such that y = Aw
w = A \ y % Returns [a, b, c] 

% To now predict values
y_hat = A*w;
figure; plot(x, y_hat, 'b*'); xlabel("x"); ylabel("y"); title("Predicted values")
legend('data','predicted'); hold off; 

%d) 
% Plotting agianst training/test data...
xplot = linspace(-5, 5, 100)'; % Not data just 'pins'
yplot1 = [sin(xplot), xplot, ones(size(xplot))] * w; % Not data just 'pins'

figure; plot(x, y, 'r+'); hold on;
plot(xplot, yplot1, 'b'); 
legend('training data'); title('training data'); hold off;

figure; plot(xtest, ytest, 'r+'); hold on;
plot(xplot, yplot1, 'b'); 
legend('test data'); title('test data'); hold off;

%e)
% ridge: same design matrix A as part c, one fit, no loop
lambda = 5;
w_ridge = (A'*A + lambda*eye(size(A,2))) \ (A'*y);
fprintf('ridge: a = %.4f, b = %.4f, c = %.4f\n', w_ridge);
% test design matrix: SAME columns, built from xtest
A_test = [sin(xtest), xtest, ones(size(xtest))];
SSE_ls = sum((ytest - A_test*w).^2);
SSE_ridge = sum((ytest - A_test*w_ridge).^2);
fprintf('test SSE: least squares = %.4f, ridge = %.4f\n', SSE_ls, SSE_ridge);