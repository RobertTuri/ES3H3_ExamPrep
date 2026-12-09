% Mock C re-attempt
clear all;
load("ES3H3_MockC_Q1.mat")

%b
figure; plot(x,y,"r+"); title("Training Dataset"); 
xlabel("X train"); ylabel("Y train");

%c
% Only on training data so 'x'
A = [sin(x), x, ones(size(x))];
w = A \ y % Prints weights
y_hat = A*w;

%d
% Separate figure: re-plotting dataset and model
xplot = linspace(min(x),max(x),200)'; 
A_xplot = [sin(xplot), xplot, ones(size(xplot))];
yplot = A_xplot*w; % NOTE: Order matters here due to dims
figure; plot(x, y, 'r+'); hold on;
plot(xplot, yplot, 'b');
xlabel('x'); ylabel('y'); title("Training Data (Red) / Test Data (Green) + Fitted Model (Blue)");
plot(xtest, ytest, "g*"); legend; hold off;

% Separate Figure #2: Training y vs. Predicted y
figure; plot(y, y_hat, 'r+'); hold on; % each cross = (true value, predicted value)
plot([min(y) max(y)],[min(y) max(y)],'k--'); % y = y_hat reference line
xlabel('actual y'); ylabel('predicted y');
title("Actual Y against predicted Y for Training")

Atest = [sin(xtest), xtest, ones(size(xtest))];
%e
% Ridge Regression 
lambda = 5;
wr = (A'*A + lambda*(eye(size(A,2)))) \ (A'*y)
y_hat_ridge = Atest*wr; % This too is on training data

SSE_ridge = sum((ytest - y_hat_ridge).^2)

y_hat_test = Atest*w;
SSE_ls = sum((ytest - y_hat_test).^2)

%f)
% Written Answer: The least squeares (ordinary) model does better on the
% test data because it has a lower SSE. Ridge regression would do better if
% there was more noise and/or unrelated variables since this would ensure
% the bias is higher for the related variable, however the weights 
% of wr and w are relatively similar and the data set is not very small.