% Friday Wk10 Mock Test - 5511028
clear; close all;
load("TestA_Q5.mat");
figure; gscatter(D, zeros(size(D)), L); title("Plotting along y = 0"); xlabel('D'); hold on;

% b)
mdl = fitmnr(D, L);
Lfit = predict(mdl,D);
B = mnrfit(D, L) % same model: B(1) = intercept, B(2) = slope, curve below is p(class 1)

%figure; gscatter(D, Lfit); title("Predictions");
% c) fitted curve and decision boundary, using the model's own coefficients
xplot = linspace(min(D),max(D),100);
yplot = 1./(1+exp(-(B(1) + B(2).*xplot))); % ./ because xplot is a vector
plot(xplot,yplot,'k-');
xb = -B(1)/B(2); % p = 0.5 where B(1) + B(2)x = 0
plot([xb xb],[0 1],'m--');
fprintf('decision boundary at D = %.3f\n', xb);

% d) accuracy and confusion matrix
acc = 100*mean(Lfit == L)
figure; confusionchart(L, Lfit,'Title','Logistic regression: confusion matrix');

% e) XOR with pure logistic regression will blindly pick a side as there
% isn't enough parameters to capture the 'pattern'. It will simply result
% to picking the best case (which in the worst case is 50% if the data is
% 'well balanced'. One technique to fix this would be to use a range of
% kernels and then use neural networks or linear regression to select the
% best mix of kernels which can make the decision boundary flexible enough.
