% Friday Wk10 Test - 5511028
load("TestB_Q2.mat")
% Background and Set up
rng('default');

% Code to set multiple runs of Linear Regression on the same dataset.
noise = 0.5;
N = 30;

for i = 1:1000
    y = r(:,2) + mvnrnd(0,noise,N);
    A = [r, ones(N,1)]; % Symbolises the y=ax + b in linear algebra

    w = A\y;
    D(:,i) = w;
end

figure; boxplot(D'); xlabel('parameter (9 = intercept)'); ylabel('estimate'); 
title('Least squares: spread over 10000 runs');

figure; plotmatrix([r,y]); sgtitle('Predictors r1-r8 and y (last row/column)');

% b) With Ridge:
clear all;
load("TestB_Q2.mat")
rng('default');
noise = 0.5; N = 30;
lambda = 10;

for i = 1:1000
    y = r(:,1) + mvnrnd(0,noise,N);
    A = [r ones(N,1)];

    w = (A'*A + lambda*(eye(size(A,2)))) \ (A'*y);
    D(:,i) = w;
end

figure; boxplot(D'); xlabel('parameter (9 = intercept)'); ylabel('estimate');
title('LP2 ridge (\lambda = 10): spread over 1000 runs'); 

% c) with lasso
clear all;
load TestB_Q2.mat
rng('default');
noise = 0.5; N = 30;
lambda_lasso = 0.1;

for i = 1:1000
    y = r(:,1) + mvnrnd(0,noise,N);
    A = [r ones(N,1)];

    [b, FitInfo] = lasso(r,y,'Lambda',lambda_lasso); % lasso fits its own intercept, so pass r, not A
    w = [b; FitInfo.Intercept];
    D(:,i) = w;
end

figure; boxplot(D'); xlabel('parameter (9 = intercept)'); ylabel('estimate');
title('LP4 lasso (\lambda = 0.1): spread over 1000 runs');

% M1: Balanced approach with x1 at 1 being favoured but large spread.
% Therefore relatively uncertain
% M2: Lower uncertainties all around which is good for the irrelevant
% varaibles but not good for the actual predictor one as this also takes a
% hit
% M3: Lasso had many anomalies and very small spreads (most of the guess is
% centred around zero for the irrelevant ones but x1 is also not very close
% to 1 as you'd expect
% Overall comment: Effectiveness of method depends on what your trade-offs
% are.