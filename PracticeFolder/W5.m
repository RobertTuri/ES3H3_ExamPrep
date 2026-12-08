clear all;
rng(3);
N = 60;
x = 10*rand(N,1);
y = 3*exp(-0.5*x) + 2*cos(x) + normrnd(0, 0.3, N, 1);
idx = randperm(N);
training_idx = idx(1:45);
test_idx = idx(46:N);
size(training_idx)
size(test_idx)
ytrain = y(training_idx);
xtrain = x(training_idx);
xtest = x(test_idx);
SC = exp(-0.5*xtrain);

A = [exp(-0.5*xtrain), cos(xtrain), ones(size(xtrain))];
w = A \ ytrain
y_hat_train = A*w;

Atest = [exp(-0.5*xtest), cos(xtest), ones(size(xtest))];
y_hat_test = Atest*w;
SSE_test = sum((y(test_idx) - y_hat_test).^2)

figure; plot(x, y, "g+"); hold on; title("Data"); plot(xtrain, ytrain, "r+");

% Separate figure: re-plotting dataset and model
xplot = linspace(min(x),max(x),100)'; 
A_xplot = [exp(-0.5*xplot), cos(xplot), ones(size(xplot))];
yplot = A_xplot*w; % NOTE: Order matters here due to dims
plot(xplot, yplot, 'b');

% d) 
lambda = 2;
wr = (A'*A + lambda*(eye(size(A,2)))) \ (A'*ytrain)
SSE_Ridge = sum((y(test_idx) - Atest*wr).^2)
% e) Ridge wins on test SSE: 0.638 vs 0.761 (LS).
% The penalty lambda*sum(w.^2) shrinks the weights (a: 3.2 -> 1.8), trading a
% little bias for lower variance, so it fits the training noise less.
% The gain is small and the test set is only 15 points, so another split could
% reverse it. Ridge helps most with many correlated predictors and little data.