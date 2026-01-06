close all;

function p = target_density(x, mu)
%Bimodal target density
p = 0.5 * normpdf(x, -mu, 1) + 0.5 * normpdf(x, mu, 1);
end

function samples = metropolis_hastings(nSteps, sigma, x0, mu)
% Metropolis-Hastings algorithm
samples = zeros(nSteps, 1);
x = x0;
for i = 1:nSteps
    % Propose new point
    x_prop = x + sigma * randn;

    % Acceptance probability
    alpha = min(1, ...
        target_density(x_prop, mu) / target_density(x, mu));

    % Accept/reject step
    if rand < alpha
        x = x_prop;
    end

    samples(i) = x;
end

end

% Parameters
mu     = 5;          % distance between modes
sigma  = 1;        % proposal standard deviation
nSteps = 10000;      % number of steps
x0     = -5;         % start in left mode

% Run Metropolis-Hastings
samples = metropolis_hastings(nSteps, sigma, x0, mu);

% Plot target density
x = linspace(-10, 10, 1000);
figure;
histogram(samples, 26, 'Normalization', 'pdf');
hold on;
plot(x, target_density(x, mu), 'k', 'LineWidth', 2);
xlabel('x');
ylabel('Density');
title('Metropolis–Hastings sampling from a bimodal distribution');
legend('M-H samples', 'Target density');
set(gca, 'FontSize', 20);

figure;
plot(samples(1:10000), 'LineWidth', 1);
xlabel('Iteration');
ylabel('x');
title('Trace plot: chain stuck in one mode');
set(gca, 'FontSize', 20);
