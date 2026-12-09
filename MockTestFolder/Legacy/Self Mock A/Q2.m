% Friday Wk10 Mock Test - 5511028
load("TestA_Q2.mat")
figure; plot(xtrain,ytrain,"r+"); hold on; plot(xtest, ytest, "b*");
xlabel('x'); ylabel('y'); legend('training','test'); title('Training and test data');

% #2: Graph of Error:
maxDeg = 10;
SSEtrain = zeros(maxDeg,1);
SSEtest  = zeros(maxDeg,1);

for n = 1:maxDeg
    Atrain = xtrain.^(n:-1:0); % columns x^n ... x^0 (x^0 = ones = the intercept)
    Atest  = xtest.^(n:-1:0); % same columns, built from the test x
    w = Atrain \ ytrain; % fit on training data only
    SSEtrain(n) = sum((ytrain - Atrain*w).^2);
    SSEtest(n)  = sum((ytest  - Atest*w).^2);
end

figure;
% semilogy() is specific on this test. Substitute to plot()
semilogy(1:maxDeg, SSEtrain, 'b-o'); hold on;
semilogy(1:maxDeg, SSEtest,  'r-o'); hold off;
xlabel('degree of polynomial'); ylabel('sum of squared errors');
legend('training data', 'test data');
title('Error vs model complexity');
[~, bestDeg] = min(SSEtest) % choose the degree from the test error

% Written Comment: I would pick the 5 order as the shape of the points
% seems to have 5 maximum/minimum point. This is also verified by it having
% one of the smallest SSE on the test data though it is relatively small.
% As a result it's hard to distinguish between this and 3 since the plot
% points' maximum/minimum areas are very close together.
% Correction: bestDeg = 3, the lowest test SSE. Pick the degree from the test
% error, not by counting turning points. Training error alone can't be used
% because it always falls as parameters are added, even when overfitting.
