% Friday Wk10 Mock Test - 5511028; Started 4:50
clear; close all;
load("TestA_Q1.mat");
figure; plot(x, y, "b*");
xlabel("x"); ylabel("y"); title("Test A Q1 data");

% Finding a,b,c in y = ax^2 + bx + c
A = [x.^2, x, ones(size(x))]; % such that y = Aw
w = A \ y % Returns [a, b, c] (no semicolon, so it prints)

% To now predict values
y_hat = A*w;
%plot(x, y_hat, 'b*'); hold on;
%legend; hold off;

% Separate figure: re-plotting dataset and model
xplot = linspace(min(x),max(x),100)';
A_xplot = [xplot.^2, xplot, ones(size(xplot))]; % sized from xplot, not typed in
yplot = A_xplot*w; % NOTE: Order matters here due to dims
figure; plot(x, y, 'r+'); hold on;
plot(xplot, yplot, 'b');
xlabel('x'); ylabel('y'); title("Data + Fitted Model"); legend('data','fitted model');

% Absolute Computing Errors (see written notes for more details)
SSE = sum((y - y_hat).^2);
disp("SSE:")
disp(SSE)

MSE = mean((y - y_hat).^2);
disp("MSE:")
disp(MSE)

MAE = mean(abs(y - y_hat));
disp("MAE:")
disp(MAE)

% Predicted vs actual
figure; plot(y, y_hat, 'r+'); hold on; % each cross = (true value, predicted value)
plot([min(y) max(y)],[min(y) max(y)],'k--'); % y = y_hat reference line
xlabel('actual y'); ylabel('predicted y');
title("Actual Y against predicted Y")

% Ex f) residual plot where residual = actual y − predicted ŷ
e = y - y_hat;
figure; plot(x, e, 'k*'); hold on; plot([min(x) max(x)],[0 0],'r--');
xlabel('x'); ylabel('residual'); title("Residuals");

% Comment answer: Quadratic is the right fit for this model as the plot
% points follow a parabolla shape. And the model is a good fit as it
% follows a straight line when looking at the residual points)
% Correction: the residuals scatter randomly around 0 with no pattern left,
% so the quadratic has captured the shape. The straight line is what the
% predicted vs actual plot shows, not the residual plot.
