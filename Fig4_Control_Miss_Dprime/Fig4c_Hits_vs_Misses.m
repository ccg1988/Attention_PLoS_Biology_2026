% by CCG @ 2025-12-23

clear; clc; close all
load('SRF_shift_test_analysis.mat')
rP_trial_sig = [] ;
rP_trial_nonsig = [] ;
rA_trial_sig = [] ;
rA_trial_nonsig = [] ;
AvP_units_raw = SRF_shift_test_analysis.hits_vs_misses;
N_trials = size(AvP_units_raw, 1);
id_rate_P = 1 ;
id_rate_A = 2 ;
id_sig = 19 ; 
id_sig_In = 20 ;
id_sig_De = 21 ;
MI_all=[];
MI_In=[];
MI_De=[];
for n = 1 : N_trials
    p_temp = AvP_units_raw(n, id_rate_P);
    a_temp = AvP_units_raw(n, id_rate_A);
    if AvP_units_raw(n, id_sig)==1 %>1 spike and significant different from spontaneous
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
    elseif AvP_units_raw(n, id_sig)==0
        rP_trial_nonsig = [rP_trial_nonsig; p_temp];
        rA_trial_nonsig = [rA_trial_nonsig; a_temp];
    end    
end    
%%
pos=get(0,'ScreenSize'); X_size=pos(3);Y_size=pos(4);
figure('position',[X_size*0.1 Y_size*0.3 X_size*0.45 Y_size*0.45]);
sz=30;

% disp_min = min([rP_trial_sig; rA_trial_sig; rP_trial_nonsig; rA_trial_nonsig]);
% disp_max = max([rP_trial_sig; rA_trial_sig; rP_trial_nonsig; rA_trial_nonsig]);
disp_min = -10;
disp_max = 105;
scatter(rP_trial_nonsig, rA_trial_nonsig, sz/2, 'o', 'MarkerEdgeColor', rgb('Silver'), 'MarkerFaceColor',rgb('White')); hold on
scatter(rP_trial_sig(rP_trial_sig<rA_trial_sig), rA_trial_sig(rP_trial_sig<rA_trial_sig), sz*1, 'x', 'MarkerEdgeColor', rgb('BlueViolet'),'LineWidth', 1); 
scatter(rP_trial_sig(rP_trial_sig>rA_trial_sig), rA_trial_sig(rP_trial_sig>rA_trial_sig), sz*1, 'x', 'MarkerEdgeColor', rgb('Green'),'LineWidth', 1); 
plot(disp_min:disp_max, disp_min:disp_max, 'k--'); hold on
xlim([disp_min disp_max]); xlabel('Misses Spikes/S')
ylim([disp_min disp_max]); ylabel('Hits Spikes/S')
xticks([0 20 40 60 80 100])
% xticklabels({'-10','10','30','50','70'})
yticks([0 20 40 60 80 100])
% yticklabels({'-10','10','30','50','70'})
title({['Non-significant stimuli above: ', num2str(length(find(rA_trial_nonsig>rP_trial_nonsig))), ' below: ', num2str(length(find(rA_trial_nonsig<rP_trial_nonsig)))], ...
    ['Significant stimuli above: ', num2str(length(find(rA_trial_sig>rP_trial_sig))), ' below: ', num2str(length(find(rA_trial_sig<rP_trial_sig)))]})
pbaspect([1 1 1])
disp(['MI_all median=', num2str(round(median(MI_all),2))])