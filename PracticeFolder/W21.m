clear all;
t = 45:0.1:85;

muH = 60; muF = 70; v = 9;           % means and VARIANCE
pF = 0.05; pH = 1 - pF;              % priors (must add to 1)

% normpdf takes the STANDARD DEVIATION: sqrt(9) = 3
LH = normpdf(t, muH, sqrt(v));
LF = normpdf(t, muF, sqrt(v));
figure; plot(t, LH, 'b', t, LF, 'r');
xlabel('t'); ylabel('p(t | class)'); legend('healthy', 'faulty');
title('Likelihoods: machine temperature');

%b) evidence and posterior
p_t = LF*pF + LH*pH;                 % every way to observe temperature t
postF = LF*pF ./ p_t;                % P(faulty | t), element-wise
figure; plot(t, postF); xlabel('t'); ylabel('P(faulty | t)'); title('Posterior');

%c)
P = @(t0) normpdf(t0,muF,3)*pF ./ (normpdf(t0,muF,3)*pF + normpdf(t0,muH,3)*pH);
% 80 is bonus but used for a sanity check
fprintf('P(faulty | 66) = %.4f, P(faulty | 80) = %.4f\n', P(66), P(80));

%d)
%a = (µ₁ − µ₂)/σ²: the slope. A bigger gap between the means, or a smaller variance, gives a steeper curve.
%b = (µ₂² − µ₁²)/(2σ²) + ln(p₁/p₂): the shift. The ln(prior ratio) term is how the prior moves the curve sideways.

a = (muF - muH)/9;
b = (muH^2 - muF^2)/18 + log(pF/pH);
tb = -b/a;
fprintf('decision boundary w* = %.2f degC\n', tb);
hold on; plot([tb tb], [0 1], 'k--'); legend('P(faulty | t)', 'boundary');