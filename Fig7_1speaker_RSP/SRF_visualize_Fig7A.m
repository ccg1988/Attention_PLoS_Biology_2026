clear; clc
% datafile_rates=analyze_rates('M71V',[638 4 ],0,[1,1]); % main Fig7A Top
% datafile_rates=analyze_rates('M3T',[2387 4 ],0,[1,1]); % main Fig7A Middle
datafile_rates=analyze_rates('M9X',[963 4 ],0,[1,1]); % main Fig7A Bottom

%2nd value is for plotting: 1(SRF), 2(SRF+PSTH), 3(SRF+PSTH+Raster)
%3rd value is direction 1(facing front)/2(facing left)/3(facing right)
%4th value is name for matching "YYW" or "ER" or any others
[datafile_SRF, best_location, number_of_peaks, tuning_area, ~,...
    rate_interpolation, srf_hfig] = analyze_srf_beta(datafile_rates, 2 ,1 , 'c'); %'T' for tranform the SRF

export_values = datafile_rates.rep_rates ;