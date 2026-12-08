%W16
clear all; 
load("WB16.mat");
x = len;
L = species;

figure; gscatter(x, L); title("Data points with Labels")

% NOTE: mnrfit() gives you P(class 1), not P(class 2). This is the biggest trap
B = mnrfit(x, L);
% B(1) = intercept (b), B(2) = slope (a)
b = B(1);
a = B(2);

P6 = mnrval(B, 6);               % 1 x 2: [P(1) P(2)]
fprintf('P(class 1 | x = 6) = %.4f\n', P6(1));

% plot the fitted logistic curve over the data range
xplot = linspace(min(x), max(x), 200);
p = 1./(1+exp(-(a*xplot + b)));
plot(xplot, p, 'k', 'LineWidth', 2, 'DisplayName', 'Fitted model: P(class 1 | D)'); title("W16 fitted logistic curve over data range");

% decision boundary: p = 0.5 when a*x + b = 0
xb = -b/a;
xline(xb, '--r');

[~, Lfit] = max(mnrval(B,x), [], 2);       % 30 x 1, values 1 or 2
acc = 100*mean(Lfit == L)

figure; confusionchart(L, Lfit, 'Title', sprintf('Logistic regression: %.1f%%', acc));


