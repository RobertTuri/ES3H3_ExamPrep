% copied code:
clear all;
rng(4);
x = (0:0.2:10)';
y = 0.8*x + 3 + normrnd(0,1,size(x));

%a)
A = [x, ones(size(x))];
w = A \ y % Prints a, b
y_hat = A*w;

step_size_array = [0.001, 0.01, 0.025, 0.03];
% r = residuals (actual y minus predicted y) for the current a and b
figure; hold on;
for step_size = step_size_array
    a = 0;
    b = 0;
    E = zeros(2000,1);
    for k = 1:2000
        % r = y - predicted y
        r = (y - (a*x + b));
        dE_da = -2*mean(x.*r); % You can either divide this by length(x) or have tiny step_size
        dE_db = -2*mean(r); % We will use mean here

        E(k) = mean(r.^2);
    
        % Finding new params
        a = a - step_size*dE_da;
        b = b - step_size*dE_db;
    end
    fprintf('eta = %.3f: a = %.4f, b = %.4f, final E = %.4g\n', step_size, a, b, E(end));
    plot(1:2000, E);
end
set(gca, 'YScale', 'log'); xlabel('iteration'); ylabel('E (log scale)');
legend('0.001', '0.01', '0.025', '0.03'); title('Cost for different \eta');

%d) stability limit: eta < 2/lambda_max of the cost Hessian
H = 2*[mean(x.^2) mean(x); mean(x) 1]; % Given in question - likely not applicable.
lmax = max(eig(H));
fprintf('lambda_max = %.3f, so eta must be < %.4f\n', lmax, 2/lmax);