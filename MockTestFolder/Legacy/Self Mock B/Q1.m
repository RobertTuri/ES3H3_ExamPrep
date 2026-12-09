% Friday Wk10 Test - 5511028
rng(0)

% Uniform:
uniform = rand(1000, 1); % Generates between 0 and 1 with array size as the arguments
uniform_scaled = (uniform - 0.25) * 8; % Range changes: -2 to 6 for example
display("Uniform:")
figure; hist(uniform_scaled); title('Uniform samples on [-2, 6]');

% Normal/Gaussian:
normal = normrnd(5, 1.5, 1000, 1); % 1000x1 samples with mu = 5, sigma = 1.5
display("Normal:")
figure; hist(normal); title('Normal samples (\mu = 10, \sigma = 1)');

% Multivariate Gaussian:
disp("multivariate guassian");
mu = [1, 0, -2]' % not 'mean': that would overwrite the built-in mean() function
Sigma = [2 0.8 0; 0.8 1 0; 0 0 0.5]
cov(MG)
N = 2000; % not 'size': that would overwrite the built-in size() function
MG = mvnrnd(mu, Sigma, N);
display("Multivariate:")
figure; plot3(MG(:,1), MG(:,2), MG(:,3), 'r+'); xlabel('x_1'); ylabel('x_2'); zlabel('x_3'); title('3D multivariate Gaussian samples'); 

% part d)
clear all;
N = 40;
uniform = rand(N, 1); % Generates between 0 and 1 with array size as the arguments
uniform_scaled = (uniform - 0.5) * 10; % Range changes: -5 to 5 for example
display("Uniform:");
figure; hist(uniform_scaled); title('Uniform samples on [-5, 5]');

x = (rand(N,1) - 0.5) * 10;
y = (rand(N,1) - 0.5) * 10;
noise = normrnd(0, 0.5, N, 1);
z = 2*x - 3*y + 1 + noise; 

% Solving a,b,c for z = ax + by + c
% Both predictor/response variables are 30x1 matrix size
A = [x, y, ones(size(x))];
w = A \ z;
fprintf('a = %.3f, b = %.3f, c = %.3f\n', w); % new response variable goes on the right
z_hat = A*w; 
figure; plot3(x,y,z_hat,'r+'); legend('data','predicted');

% Plotting predicted z values vs real.
figure; plot(z, z_hat, 'b*'); hold on; 
plot([min(z) max(z)],[min(z) max(z)],'k--');
xlabel('actual z'); ylabel('predicted z'); title("Predicted z values vs. real");

MSE = mean((z - z_hat).^2)