% by CCG @ 2025-12-23

clear; clc; close all
load('SRF_shift_test_analysis.mat')
rP_trial_sig = [] ;
rP_trial_nonsig = [] ;
rA_trial_sig = [] ;
rA_trial_nonsig = [] ;
AvP_units_raw = SRF_shift_test_analysis.targets_vs_passive; %% 1353*37 double, include both Hits&Misses
N_trials = size(AvP_units_raw, 1);
id_rate_P = 1 ;
id_rate_A = 2 ;
id_sig = 19 ; 
id_sig_In = 20 ;
id_sig_De = 21 ;
MI_all = [];
MI_In = [];
MI_De = [];
id_hit_rate = 25 ;
id_mean_hit_rate = 26 ;
id_mean_false_alarm_rate = 27 ;
Dprime_all = [];
Hit_all = [];
FA_all = [];
for n = 1 : N_trials
    p_temp = AvP_units_raw(n, id_rate_P);
    a_temp = AvP_units_raw(n, id_rate_A);
    hit_rate = AvP_units_raw(n, id_hit_rate); 
    hit_rate(hit_rate>0.99) = 0.99; hit_rate(hit_rate<0.01) = 0.01;
    FA_rate = AvP_units_raw(n, id_mean_false_alarm_rate);
    FA_rate(FA_rate>0.99) = 0.99; FA_rate(FA_rate<0.01) = 0.01;
    if AvP_units_raw(n, id_sig)==1 && ~isnan(hit_rate+FA_rate) %>1 spike and significant different from spontaneous && existence of hit and false alarm
        rP_trial_sig = [rP_trial_sig; p_temp];
        rA_trial_sig = [rA_trial_sig; a_temp];
        MI_temp = (a_temp - p_temp)/(a_temp + p_temp) ;
        if abs(MI_temp)>1
            MI_temp = sign(MI_temp);
        end     
        MI_all = [MI_all; MI_temp] ; %=SRF_shift_test_analysis.MI_hits_vs_passive_sig      
        if AvP_units_raw(n, id_sig_In)==1
            MI_In = [MI_In; MI_temp] ; %=SRF_shift_test_analysis.MI_hits_vs_passive_sig_increases
        elseif AvP_units_raw(n, id_sig_De)==1
            MI_De = [MI_De; MI_temp] ;
        end    
        
        Hit_all = [Hit_all; hit_rate];
        FA_all = [FA_all; FA_rate];
        Dprime_temp_hit = norminv(hit_rate);
        Dprime_temp_FA = norminv(FA_rate);
        Dprime_temp = Dprime_temp_hit - Dprime_temp_FA;
        if isnan(Dprime_temp)
            disp(n)
        end    
        Dprime_all = [Dprime_all; Dprime_temp] ;
    elseif AvP_units_raw(n, id_sig)==0
        rP_trial_nonsig = [rP_trial_nonsig; p_temp];
        rA_trial_nonsig = [rA_trial_nonsig; a_temp];
    end    
end    
%%
pos=get(0,'ScreenSize'); X_size=pos(3);Y_size=pos(4);
figure('position',[X_size*0.1 Y_size*0.3 X_size*0.45 Y_size*0.45]);
sz=30;

hit_pos = Hit_all(MI_all > 0);
FA_pos = FA_all(MI_all > 0);
dprime_pos = Dprime_all(MI_all > 0);
mi_pos     = MI_all(MI_all > 0);

hit_neg = Hit_all(MI_all < 0);
FA_neg = FA_all(MI_all < 0);
dprime_neg = Dprime_all(MI_all < 0);
mi_neg     = MI_all(MI_all < 0);

med_d_pos = median(dprime_pos);
med_d_neg = median(dprime_neg);
med_mi_pos = median(mi_pos);
med_mi_neg = median(mi_neg);

fprintf('--- Statistics ---\n');
fprintf('Condition MI > 0 (Purple): Median Hit = %.3f, Median FA = %.3f\n', median(hit_pos), median(FA_pos));
fprintf('Condition MI > 0 (Purple): Median d'' = %.3f, Median MI = %.3f\n', med_d_pos, med_mi_pos);
fprintf('Condition MI > 0 (Purple): num. d'' >=1 # %.0f, percent = %.2f\n', numel(find(dprime_pos>=1)), numel(find(dprime_pos>=1))/numel(dprime_pos));
fprintf('Condition MI > 0 (Purple): num. d'' >=1.5 # %.0f, percent = %.2f\n', numel(find(dprime_pos>=1.5)), numel(find(dprime_pos>=1.5))/numel(dprime_pos));

fprintf('Condition MI < 0 (Green) : Median Hit = %.3f, Median FA = %.3f\n', median(hit_neg), median(FA_neg));
fprintf('Condition MI < 0 (Green) : Median d'' = %.3f, Median MI = %.3f\n', med_d_neg, med_mi_neg);
fprintf('Condition MI < 0 (Green): num. d'' >=1 # %.0f, percent = %.2f\n', numel(find(dprime_neg>=1)), numel(find(dprime_neg>=1))/numel(dprime_neg));
fprintf('Condition MI < 0 (Green): num. d'' >=1.5 # %.0f, percent = %.2f\n', numel(find(dprime_neg>=1.5)), numel(find(dprime_neg>=1.5))/numel(dprime_neg));

% scatter(dprime_pos, mi_pos, sz*1, 'x', 'MarkerEdgeColor', rgb('BlueViolet'),'LineWidth', 1); hold on
% scatter(med_d_pos, med_mi_pos, sz*2, 'x', 'MarkerEdgeColor', rgb('Black'),'LineWidth', 3);
% scatter(dprime_neg, mi_neg, sz*1, 'x', 'MarkerEdgeColor', rgb('Green'),'LineWidth', 1); 
% scatter(med_d_neg, med_mi_neg, sz*2, 'x', 'MarkerEdgeColor', rgb('Black'),'LineWidth', 3);
% xlim([-3 5]); 
% xlabel('Behavioral sensitivity (d'')')
% ylabel('Modulation index (MI)')

scatter(mi_pos, dprime_pos, sz*1, 'x', 'MarkerEdgeColor', rgb('BlueViolet'),'LineWidth', 1); hold on
scatter(med_mi_pos, med_d_pos, sz*2, 'x', 'MarkerEdgeColor', rgb('Black'),'LineWidth', 3);
scatter(mi_neg, dprime_neg, sz*1, 'x', 'MarkerEdgeColor', rgb('Green'),'LineWidth', 1); 
scatter(med_mi_neg, med_d_neg, sz*2, 'x', 'MarkerEdgeColor', rgb('Black'),'LineWidth', 3);
% ylim([-3 5]);  % full range
ylim([-1 4]);
yticks(-1:1:4)
ylabel('Behavioral sensitivity (d'')')
xlabel('Modulation index (MI)')

pbaspect([1 1 1])
% %% Extract variables for clearer code
% % --- 1. Data Preparation ---
% % fa_rate = AvP_units_raw(AvP_units_raw(:, id_sig)==1, id_mean_false_alarm_rate);
% % hit_rate = AvP_units_raw(AvP_units_raw(:, id_sig)==1, id_hit_rate);
% % firing_rate = AvP_units_raw(AvP_units_raw(:, id_sig)==1, id_rate_A);
% fa_rate = AvP_units_raw(:, id_mean_false_alarm_rate);
% hit_rate = AvP_units_raw(:, id_hit_rate);
% firing_rate = AvP_units_raw(:, id_rate_P); %>>>>>>>>>>>>>>Either passive or active*****************
% 
% % --- 2. Statistical Analysis (Linear Regression) ---
% % We use fitlm to get R-squared and P-values easily
% mdl_fa = fitlm(fa_rate, firing_rate);
% mdl_hit = fitlm(hit_rate, firing_rate);
% 
% % Extract Stats
% r2_fa = mdl_fa.Rsquared.Ordinary;
% p_fa = mdl_fa.Coefficients.pValue(2); % p-value of the slope
% 
% r2_hit = mdl_hit.Rsquared.Ordinary;
% p_hit = mdl_hit.Coefficients.pValue(2); % p-value of the slope
% 
% % --- 3. Visualization ---
% figure; hold on;
% 
% % A. Plot Scatter Points
% % Note: 0 values in firing_rate will not show on Log scale. 
% % You might need to add a small constant (e.g., +0.1) if you have 0 Hz units.
% h1 = scatter(fa_rate, firing_rate, 30, rgb('BlueViolet'), 'filled', 'MarkerFaceAlpha', 0.3);
% h2 = scatter(hit_rate, firing_rate, 30, rgb('Green'), 'filled', 'MarkerFaceAlpha', 0.3);
% 
% % B. Plot Linear Fit Lines
% % We define a smooth range for plotting the lines
% x_grid = linspace(0, 1, 100)'; 
% 
% % Predict Y values based on the linear models
% y_pred_fa = predict(mdl_fa, x_grid);
% y_pred_hit = predict(mdl_hit, x_grid);
% 
% % Plot the lines
% plot(x_grid, y_pred_fa, 'Color',rgb('BlueViolet'), 'LineWidth', 2);
% plot(x_grid, y_pred_hit, 'Color',rgb('Green'), 'LineWidth', 2);
% 
% % --- 4. Formatting Axes & Labels ---
% % set(gca, 'YScale', 'log'); % Set Y-axis to Log10 scale
% 
% % Custom Y-Ticks as requested (-20:20:100)
% % Note: Log axis will only show the positive ticks (20, 40, 60, 80, 100)
% yticks(-20:20:100); 
% ylim([-20 100]); % Adjust lower limit to >0 so log plot works (e.g., 1 or 0.1)
% 
% xlabel('Behavioral Rate (Prob.)');
% ylabel('Firing Rate (Hz)');
% title('Modulation Effect: Hit vs False Alarm');
% 
% % --- 5. Add Legend with Stats ---
% % Create dynamic legend labels with R2 and p-values
% legend_str_fa = sprintf('False Alarm (R^2=%.5f, p=%.5f)', r2_fa, p_fa);
% legend_str_hit = sprintf('Hit Rate (R^2=%.5f, p=%.5f)', r2_hit, p_hit);
% 
% legend([h1, h2], {legend_str_fa, legend_str_hit}, 'Location', 'best');
% 
% grid on;
% hold off;
%% Color-Coded 2D Scatter
% figure; % show how False Alarm Rate influences that relationship
% % X = Hit Rate, Y = Firing Rate, Color = False Alarm Rate
% scatter(hit_rate, firing_rate, 50, fa_rate, 'filled', 'MarkerFaceAlpha', 0.3);
% 
% xlabel('Hit Rate');
% ylabel('Firing Rate');
% title('Hit Rate vs. Firing Rate (Colored by FA Rate)');
% 
% % Create a colormap (e.g., cool/warm) to clearly see low vs high FA
% colormap('jet'); 
% c = colorbar;
% c.Label.String = 'False Alarm Rate';
% grid on;
%%
% figure;
% % X = FA, Y = Hit, Z = Firing Rate
% scatter3(fa_rate, hit_rate, firing_rate, 40, firing_rate, 'filled');
% 
% xlabel('False Alarm Rate');
% ylabel('Hit Rate');
% zlabel('Firing Rate');
% title('Joint Effect of Hit and FA Rates on Firing');
% 
% % Add a colorbar to emphasize the Z-axis (Firing Rate)
% c = colorbar;
% c.Label.String = 'Firing Rate';
% view(45, 30); % Adjust angle for better visibility
% grid on;