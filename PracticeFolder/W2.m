% W2
clear all;
load("WB02.mat");

Deg = [1, 2, 4, 8, 9];
maxDeg = max(Deg);
MSEtrain = zeros(size(Deg));
MSEtest  = zeros(size(Deg));

figure; plot(xs,ys,'r*'); xlim([-4 4]); ylim([-2 12]); hold on;
for n = Deg
    Atrain = xs.^(n:-1:0); % columns x^n ... x^0 (x^0 = ones = the intercept)
    %Atest  = xtest.^(n:-1:0); % same columns, built from the test x
    w = Atrain \ ys; % fit on training data only

    plot(xs,Atrain*w);

    MSEtrain(n) = mean((ys - Atrain*w).^2);
    disp("Number of orders")
    disp(n)
    disp(MSEtrain(n));

    w_pred = (xs.^(n:-1:0)) \ ys;
    pred45(n) = (4.5.^(n:-1:0)) * w_pred;

    fprintf('prediction at x = 4.5 is %.3f\n', pred45(n));
end
legend; hold off;

figure;
plot(1:maxDeg, MSEtrain, 'b-o'); hold on;
xlabel('degree of polynomial'); ylabel('sum of squared errors');
title('Error vs model complexity');
[~, bestDeg] = min(MSEtrain) % choose the degree from the test error

% Written answer: It is massively overfit and 4.5 is not part of the
% training data so it would have to extrapolate from an overfit model.
% Something more likely to work based on the data visualisation 
