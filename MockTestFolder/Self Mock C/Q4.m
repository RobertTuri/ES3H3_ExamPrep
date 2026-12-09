% Friday Wk10 Test - 5511028
clear all;
load("ES3H3_MockC_Q4.mat");
figure; gscatter(X(:,1), X(:,2), L);

%b
mdl = fitmnr(X, L);
Lfit = predict(mdl,X);

figure; gscatter(X(:,1), X(:,2), Lfit); title("Predictions");

% Confusion Matrix
figure; confusionchart(L, Lfit,'Title','Ex: logistic regression');

acc = 100* mean(Lfit==L)

% The model falls back to predicting the majority class: 62.5%.

%c - Using a gaussian Kernel:
beta = 0.1;
mu2 = [2 2];
K = zeros(400,1);

for i = 1:400
    x = X(i,:); % Follows a) row idea
    K(i) = exp(-beta * (x - mu2) * (x - mu2)'); % mu2 = [0 0];
end

figure; gscatter(K, zeros(400,1), L); title("Kernel space");

% Logistic Regression
model2 = fitmnr(K, L);
Lfit2 = predict(model2,K);

figure; gscatter(X(:,1), X(:,2), Lfit2); title("Predicted Models")
figure; confusionchart(L,Lfit2,'Title','Ex: Gaussian kernel + logistic regression');

acc2 = 100 * mean(Lfit2==L)

%d
% Written Answer: b is simply 'dumb' logic it picks the decision boundary
% which guesses that all points belong to the class with most points. This
% is because it can't produce something better as there is no linear
% solution
%                 in c the transformation of the kernel works because you
%                 are adding a dimension which can split the space in a
%                 linear way, the way I went about selecting a mu value for
%                 part d was by looking at which points (2,2) the cluster
%                 of values centred around.

%%
%e
nnlabels = [L==1 L==2];
% Everywhere else samples are rows; the NN toolbox wants columns, so transpose both
fprintf('inputs %d x %d, targets %d x %d\n', size(X'), size(nnlabels'));


% patternnet(hidden) = network with 'hidden' neurons ("Layer size" in nprtool).
hidden = 5;
net = patternnet(hidden);
net.divideParam.trainRatio = 0.70;
net.divideParam.valRatio = 0.15;
net.divideParam.testRatio = 0.15;
[net, tr] = train(net, X', nnlabels');

% net(X') gives one COLUMN per sample, one ROW per class; each column adds to 1.
% e.g. out = [0.9 0.2 0.4; 0.1 0.8 0.6]
% max(out, [], 1) goes DOWN each column; its 2nd output = winning row = class.
% (Logistic regression used max(P, [], 2) because there samples are rows.)
% accTest uses only the test-split samples: the fairer number to quote.
out = net(X');
[~, Lnn] = max(out, [], 1);
Lnn = Lnn';
acc = 100*mean(Lnn == L);
accTest = 100*mean(Lnn(tr.testInd) == L(tr.testInd));
fprintf('accuracy (all data) = %.1f%%, accuracy (test split) = %.1f%%\n', acc, accTest);

% gscatter coloured by the PREDICTED class shows the boundary the network learnt.
% confusionchart(actual, predicted): actual labels first.
figure; gscatter(X(:,1), X(:,2), Lnn); xlabel('x_1'); ylabel('x_2');
title(sprintf('Neural network predictions (%d neurons)', hidden));
figure; confusionchart(L, Lnn, 'Title', sprintf('Neural network (%d neurons): %.1f%%', hidden, acc));