clear; clc
% datafile_rates=analyze_rates('M9X',[842 4 ],0,[1,1]); % Fig2A == SuppFig1A
% datafile_rates=analyze_rates('M71V',[2522 5 ],0,[1,1]); % Fig2C == SuppFig1F

% datafile_rates=analyze_rates('M71V',[1209 4 ],0,[1,1]); % SuppFig1C
% datafile_rates=analyze_rates('M9X',[1436 4 ],0,[1,1]); % SuppFig1D
% datafile_rates=analyze_rates('M71V',[2205 4 ],0,[1,1]); % SuppFig1E

%2nd value is for plotting: 1(SRF), 2(SRF+PSTH), 3(SRF+PSTH+Raster)
%3rd value is direction 1(facing front)/2(facing left)/3(facing right)
%4th value is name for matching "YYW" or "ER" or any others
[datafile_SRF, best_location, number_of_peaks, tuning_area, ~,...
    rate_interpolation, srf_hfig] = analyze_srf_beta(datafile_rates, 3 ,1 , 'c'); %'T' for tranform the SRF

export_values = datafile_rates.rep_rates ;