load("WB01.mat");
y = response1; x = inputs;
figure; plot(x,y,"r+"); title("X against Y | WB01.mat dataset")

% Note 30x1 dimension
A = [x, ones(30,1)];
w = A \ y
y_hat = A*w;

xplot = linspace(min(x),max(x),200)';
Aplot = [xplot, ones(size(xplot))];
yplot = A*w;

% Predicted vs actual
figure; plot(y, y_hat, 'r+'); hold on; % each cross = (true value, predicted value)
plot([min(y) max(y)],[min(y) max(y)],'k--'); % y = y_hat reference line
xlabel('actual y'); ylabel('predicted y');
title("Actual Y against predicted Y"); hold off;

MSE = mean((y - y_hat).^2);
disp("MSE:")
disp(MSE)

% f) 

A2 = [x.^2, x, ones(size(x))];
w2 = A2 \ y
y_hat2 = A2*w2;

figure; plot(x, y, "r+"); hold on; plot(x, y_hat); plot(x, y_hat2, "b-"); 
title("Both fitted models"); legend;

MSE2 = mean((y - y_hat2).^2);
disp("MSE for 2nd order polynomial:")
disp(MSE2)

% Comment answer: Both the MSE being lower and the model visually fitting
% better suggest a 2nd order polynomial is a much better fit for this data
% as it follows the same shape with very few outliers.