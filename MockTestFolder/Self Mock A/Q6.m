% Friday Wk10 Mock Test - 5511028
% Methodolgy is to use normpdf and nuance is to root 10. Didn't have enough
% time to figure out the way w, orange and apples relates to each variable
% despite recognising this is a formerly covered example.
clear;
w = 50:0.1:110;

po = normpdf(w, 70, sqrt(10));   
pa = normpdf(w, 90, sqrt(10));    

figure; plot(w, po, 'r', w, pa, 'g');
xlabel('weight w (g)'); ylabel('p(w|fruit)'); legend('orange','apple');
title('Likelihoods');

% Q6 b) priors, evidence and posterior
p_or = 0.5; p_ap = 0.5;
pw = po*p_or + pa*p_ap;          % evidence p(w)
post = po*p_or ./ pw;            % posterior p(orange|w), './' because these are vectors
figure; plot(w, post, 'b'); hold on;
xlabel('weight w (g)'); ylabel('p(orange|w)'); title('Posterior p(orange|w)');

% Q6 c) posterior at w = 78
w0 = 78;
po0 = normpdf(w0, 70, sqrt(10));
pa0 = normpdf(w0, 90, sqrt(10));
post78 = po0*p_or ./ (po0*p_or + pa0*p_ap)

% Q6 d) change the prior and plot on the same figure
p_or2 = 0.8; 
p_ap2 = 0.2;
post2 = po*p_or2 ./ (po*p_or2 + pa*p_ap2);
plot(w, post2, 'r--'); legend('p(orange) = 0.5','p(orange) = 0.8');

% The posterior is a sigmoid (logistic) curve: near 1 for light fruit,
% near 0 for heavy fruit, crossing 0.5 at w = 80 (halfway between the means).
% With p(orange) = 0.8 the curve shifts right (crosses 0.5 at ~80.7 g),
% because oranges are more common, so more evidence (a heavier fruit)
% is needed before calling it an apple. The shape stays the same.