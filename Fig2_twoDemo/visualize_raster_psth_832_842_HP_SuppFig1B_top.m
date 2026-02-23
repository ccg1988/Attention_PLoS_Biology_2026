clear; clc; 
% close all
CH = 4 ;
stim_select = 1 ;             % relative stimulus in stim_list; <=5  @Fig2A Background=2, Targets=3-7-10-23
stim_select_P = 8 ;           % relative=fixed stimulus in stim_list

bin_ms = 50 ;
file_name='M9X0831'; % same session as Fig1D-F
[spikeTimes, spikeMat, pre_ms, stim_ms, post_ms, t_ms, stim_list] = spike_extract(file_name, CH);
nrep = numel(spikeTimes{stim_select});

file_name_P='M9X0842';
[spikeTimes_P, spikeMat_P, ~, ~, ~, ~, stim_list_P] = spike_extract(file_name_P, CH);

pos=get(0,'ScreenSize'); X_size=pos(3);Y_size=pos(4);
figure('position',[X_size*0.05 Y_size*0.2 X_size*0.6 Y_size*0.3]);

% --- NEW: Initialize empty arrays to store data for Excel ---
hits_reps = [];
hits_times = [];
passive_reps = [];
passive_times = [];
% ------------------------------------------------------------

subplot(1,3,1)
patch([0 stim_ms stim_ms 0], [0 0 nrep+1 nrep+1], [0.9 0.9 0.9],'EdgeColor', 'none', 'FaceAlpha', 0.25); hold on
for r = 1:nrep
    x = spikeTimes{stim_select}{r};
    if ~isempty(x)
        plot(x, r*ones(size(x)), 'k.', 'MarkerSize', 8); hold on
        
        % --- NEW: Append data for the "Hits" condition ---
        hits_times = [hits_times; x(:)]; % x(:) ensures it is a column vector
        hits_reps = [hits_reps; r * ones(length(x), 1)];
        % -------------------------------------------------
    end
end
xlim([t_ms(1) t_ms(end)]); ylim([0 nrep + 1]); xlabel('Time from stimulus onset (ms)'); ylabel('Repeat #');
title(sprintf('Background Location %d', stim_list(stim_select))); set(gca, 'Box', 'off');

subplot(1,3,2)
nrep = numel(spikeTimes_P{stim_select_P});
patch([0 stim_ms stim_ms 0], [0 0 nrep+1 nrep+1], [0.9 0.9 0.9],'EdgeColor', 'none', 'FaceAlpha', 0.25);hold on
for r = 1:nrep
    x = spikeTimes_P{stim_select_P}{r};
    if ~isempty(x)
        plot(x, r*ones(size(x)), 'k.', 'MarkerSize', 8); hold on
        
        % --- NEW: Append data for the "Passive" condition ---
        passive_times = [passive_times; x(:)]; % x(:) ensures it is a column vector
        passive_reps = [passive_reps; r * ones(length(x), 1)];
        % ----------------------------------------------------
    end
end
xlim([t_ms(1) t_ms(end)]); ylim([0 nrep + 1]); xlabel('Time from stimulus onset (ms)'); ylabel('Repeat #');
title(sprintf('Passive Location %d', stim_list_P(stim_select_P))); set(gca, 'Box', 'off');

% --- NEW: Export compiled data to Microsoft Excel ---
% 1. Create tables with clearly named columns
T_hits = table(hits_reps, hits_times, 'VariableNames', {'Repetition_Number', 'Spike_Time_ms'});
T_passive = table(passive_reps, passive_times, 'VariableNames', {'Repetition_Number', 'Spike_Time_ms'});

% 2. Define your output filename
output_xlsx = 'SuppFig1B_Top_Raw_Data.xlsx';

% 3. Write tables to separate sheets in the same file
writetable(T_hits, output_xlsx, 'Sheet', '1B_Background');
writetable(T_passive, output_xlsx, 'Sheet', '1B_Passive');

disp(['Success! Raw data exported to: ', fullfile(pwd, output_xlsx)]);
% ----------------------------------------------------