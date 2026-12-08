% Friday Wk10 Mock Test - 5511028
clear; close all;
load("TestA_Q3.mat");
figure; plotmatrix([r y]); sgtitle('Predictors r1-r6 and y (last row/column)'); % last row/column is y

% b) OLS: same as ML1, the design matrix just has more columns
N = size(r,1);
X = [r ones(N,1)];
w_ols = X \ y

% c) ridge with lambda = 5 on the SAME loaded y
% (the old ML2 loop regenerated y and overwrote the data from the file)
lambda = 5;
w_ridge = (X'*X + lambda*eye(size(X,2))) \ (X'*y)

% d) compare the two sets of coefficients
figure; bar([w_ols w_ridge]); legend('OLS','ridge \lambda = 5'); title('OLS vs ridge coefficients');
xlabel('parameter (7 = intercept)'); ylabel('value');

% e) coefficient paths as lambda grows
lvec = 0:1:50;
P = zeros(size(X,2), length(lvec));
for i = 1:length(lvec)
    P(:,i) = (X'*X + lvec(i)*eye(size(X,2))) \ (X'*y);
end
figure; plot(lvec, P'); xlabel('\lambda'); ylabel('parameter value'); title('Ridge coefficients vs \lambda');
legend('r1','r2','r3','r4','r5','r6','intercept');

% f) Written: (your answer)
