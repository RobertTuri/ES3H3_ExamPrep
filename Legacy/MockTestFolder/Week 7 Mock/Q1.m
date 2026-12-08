% Friday Week 7 Mock - 5511028
% Q1

load('ES3H3_Mock_Q1.mat');
figure; plot(x,y,'r+'); title("Q1 Mock Data-set");
xlabel('x'); ylabel('y');

% y = ax + b
A = [x ,ones(size(x))];
w = A \ y % Reveals matrix of 'a' and 'b'.

y_hat = A*w;

% Plotting Model with 'pins'
xplot = linspace(min(x),max(x),100)';
A_xplot = [xplot, ones(size(xplot))];
yplot = A_xplot*w;

% Separate figure: re-plotting dataset and model
figure; plot(x, y, 'r+'); hold on;
plot(xplot, yplot, 'b');
xlabel('x'); ylabel('y'); title("Data + Fitted Model"); legend('data','fitted model'); hold off;

figure; plot(y, y_hat, 'r+'); hold on; % each cross = (true value, predicted value)
plot([min(y) max(y)],[min(y) max(y)],'k--'); % y = y_hat reference line
xlabel('actual y'); ylabel('predicted y');
title("Actual Y against Model's predicted Y"); hold off;

display("Script finished running");
