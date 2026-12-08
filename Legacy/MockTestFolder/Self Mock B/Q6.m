% Friday Wk10 Test - 5511028
clear all; load("TestB_Q6.mat");
figure; gscatter(X(:,1),X(:,2),L); title('original data');

% fit logistic regression model that maps X to Y
mdl = fitmnr(X,L); 

% this uses the data in X and the model mdl to provide predictions 
Yfit = predict(mdl,X); 

% plot predictions
figure; gscatter(X(:,1),X(:,2),Yfit); title('predictions'); 

% generate confusion matrix
figure; confusionchart(L,Yfit,'Title','Simple LR: confusion matrix');

% c)
mu2 = [0 0];
beta = 0.1; % Initial guess (most get 100% accuracy)
K = zeros(500,1);

for i = 1:500
    x = X(i,:); % Follows a) row idea
    K(i) = exp(-beta * (x - mu2) * (x - mu2)'); % mu2 = [0 0];
end

figure; gscatter(K, zeros(500,1), L); title("Kernel space");

% Logistic Regression
model2 = fitmnr(K, L);
Lfit2 = predict(model2,K);

figure; gscatter(X(:,1), X(:,2), Lfit2); title("Predicted Models")
figure; confusionchart(L,Lfit2,'Title','Ex2: Gaussian kernel + logistic regression');

acc2 = 100 * mean(Lfit2==L)

% (b) LR draws one straight-line boundary; class 2 surrounds class 1 in a ring, so
% no straight line separates them (60%).
% (c) The kernel turns distance from the origin into one feature; a single
% threshold on it separates the classes (100%).
% NN results vary because the weights start random and the 70/15/15 split is
% random each run; rng(1) makes it repeatable.

% Final Part:
nnlabels = [L==1 L==2];

% Neural network with 5 hidden neurons
rng(1); % Same random start each run
net = patternnet(5);
net = train(net, X', nnlabels');

% Predict/Measure Accuracy
% Network outputs: 2 x N, one score per class
y = net(X');

% Predicted class = row with the highest score
[~, Lfit] = max(y);
Lfit = Lfit';

acc = 100 * mean(Lfit == labels)
figure; confusionchart(labels, Lfit,'Title','Ex: neural network (5 neurons)');