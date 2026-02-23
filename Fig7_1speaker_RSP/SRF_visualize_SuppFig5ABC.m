clear; clc

% datafile_rates=analyze_rates('M9X',[1986 4 ],0,[1,1]); % Supplement Fig5A

% datafile_rates=analyze_rates('M9X',[3146 4 ],0,[1,1]); % Supplement Fig5B-1st
% datafile_rates=analyze_rates('M71V',[3171 4 ],0,[1,1]); % Supplement Fig5B-2nd
% datafile_rates=analyze_rates('M71V',[2391 5 ],0,[1,1]); % Supplement Fig5B-3rd
datafile_rates=analyze_rates('M9X',[1634 4 ],0,[1,1]); % Supplement Fig5B-4th

%2nd value is for plotting: 1(SRF), 2(SRF+PSTH), 3(SRF+PSTH+Raster)
%3rd value is direction 1(facing front)/2(facing left)/3(facing right)
%4th value is name for matching "YYW" or "ER" or any others
[datafile_SRF, best_location, number_of_peaks, tuning_area, ~,...
    rate_interpolation, srf_hfig] = analyze_srf_beta(datafile_rates, 2 ,1 , 'c'); %'T' for tranform the SRF

export_values = datafile_rates.rep_rates ;