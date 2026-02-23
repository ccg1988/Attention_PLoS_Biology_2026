% Clear workspace
clear; close all; clc;

% --- User Data Input ---
% Condition 1: MI > 0 (Purple)
cond1.name = 'MI > 0 (Purple)';
cond1.d_prime = 1.375; 
cond1.color = rgb('BlueViolet'); % Purple
% If you HAVE median Hit/FA, uncomment and enter them below:
cond1.hit_rate = 0.667; 
cond1.fa_rate = 0.2;  

% Condition 2: MI < 0 (Green)
cond2.name = 'MI < 0 (Green)';
cond2.d_prime = 0.684;
cond2.color = rgb('Green');   % Green
% If you HAVE median Hit/FA, uncomment and enter them below:
cond2.hit_rate = 0.50; 
cond2.fa_rate = 0.2;  

% --- Setup Calculations ---
conditions = [cond1, cond2];
sigma = 1; % Standard SDT assumption
mu_noise = 0;

figure('Color', 'w', 'Position', [100, 100, 1000, 200]);

for i = 1:2
    c = conditions(i);
    subplot(1, 2, i); hold on;
    
    % 1. Determine Signal Mean and Criterion
    mu_signal = c.d_prime;
    
    % If User provided Hit/FA, calculate exact Criterion (C)
    if isfield(c, 'hit_rate') && isfield(c, 'fa_rate')
        % C = -0.5 * (z(H) + z(FA)) is one def, or use inverse mapping:
        % We map based on FA rate relative to Noise distribution
        criterion = norminv(1 - c.fa_rate, mu_noise, sigma);
    else
        % Default: Unbiased (intersects at d'/2)
        criterion = c.d_prime / 2; 
    end
    
    % 2. Generate Curves
    x = -4 : 0.01 : (mu_signal + 4);
    y_noise = normpdf(x, mu_noise, sigma);
    y_signal = normpdf(x, mu_signal, sigma);
    
    % 3. Plot Shaded Areas (Hit & FA)
    % Hit Area (under Signal, right of criterion)
    idx_hit = x >= criterion;
    area(x(idx_hit), y_signal(idx_hit), 'FaceColor', c.color, ...
        'EdgeColor', 'none', 'FaceAlpha', 0.3, 'DisplayName', 'Hit Area');
    
    % FA Area (under Noise, right of criterion)
    idx_fa = x >= criterion;
    area(x(idx_fa), y_noise(idx_fa), 'FaceColor', [0.5 0.5 0.5], ...
        'EdgeColor', 'none', 'FaceAlpha', 0.3, 'DisplayName', 'FA Area');
    
    % 4. Plot Lines
    plot(x, y_noise, 'k--', 'LineWidth', 2, 'DisplayName', 'Noise');
    plot(x, y_signal, '-', 'Color', c.color, 'LineWidth', 3, 'DisplayName', 'Signal');
    xline(criterion, 'k-', 'LineWidth', 1.5, 'DisplayName', 'Threshold');
    
    % 5. Annotation text
    title(sprintf('%s\nMedian d'' = %.3f', c.name, c.d_prime), 'FontSize', 14);
    xlabel('Evidence Variable');
    
    % Add d' arrows
    y_arr = max(y_signal)*1.05;
    % Draw arrow from 0 to d'
    quiver(0, y_arr, c.d_prime, 0, 0, 'MaxHeadSize', 0.1, 'Color', 'k', 'LineWidth', 1.5);
    quiver(c.d_prime, y_arr, -c.d_prime, 0, 0, 'MaxHeadSize', 0.1, 'Color', 'k', 'LineWidth', 1.5);
    text(c.d_prime/2, y_arr+0.02, 'd''', 'Horiz', 'center');
    
    ylim([0, 0.5]);
    box off;
end

% Add global legend
lgd = legend('Hit Area', 'FA Area', 'Noise', 'Signal', 'Threshold');
set(lgd, 'Position', [0.45, 0.02, 0.1, 0.05], 'Orientation', 'horizontal');

% Save
exportgraphics(gcf, 'TwoCondition_Dprime.pdf', 'ContentType', 'vector');