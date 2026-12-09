% Friday Wk10 Test - 5511028
x = -10:0.01:10;
f = 15*sin(x) + x.^2 - 15;
[fmin, imin] = min(f);
xmin = x(imin)
figure; plot(x, f); hold on; plot(xmin, fmin, 'kp', 'MarkerSize', 12);
xlabel('x'); ylabel('f(x)'); title('f(x) with grid minimum');

% N = No of iterations (how slowly cooling is simulated)
% sigma = Size of the random jumps (similar to learning rate/step_size)
clear;
x_0 = 7;
N = 50;
sigma = 10;

% Simulated annealing: y = 15 sin x + x^2 - 15
T_0 = 10;
f = @(x) 15*sin(x) + x.^2 - 15;

x = x_0;
y = f(x);
best = x; % best point found so far
% Each loop: cool T, propose a random jump, accept if better or with probability exp(-dy/T) if worse
for k = 1:N
    T = T_0*(1 - (k-1)/N);
    x_new = x + normrnd(0, sigma);
    y_new = f(x_new);
    dy = y_new - y;
    if dy < 0 || rand < exp(-dy/T)
        x = x_new;
        y = y_new;
    end
    if f(x) < f(best), best = x; end % keep the best point seen
end
display("Converged value:"); x
display("Best value found:"); best

xplot = -10:0.1:10;
yplot = f(xplot);
figure; plot(xplot,yplot); hold on; plot(x,y,'r*'); plot(best,f(best),'g*');
legend('f(x)','final point','best point'); title('Ex4: simulated annealing');
xlabel('x'); ylabel('y');

% c) Because with simulated annealing you have a more exploratory approach,
% if gradient descent finds a local minimum it can't stay there as
% mathematically it is never meant to increase. Where as SA is a better
% tool as it can go up or down and eventually settles and finds all
% minimums within it's range.