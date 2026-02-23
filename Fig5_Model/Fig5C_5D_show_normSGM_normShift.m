% Run this program after "data_extract.m"
% Prescribed axis values (order will be kept in the plot) 
normList = [ 2  4  6  8 10 12 14 16 18 20 ];   % 10 values  (x-axis)
shiftList = [ 1, 2, 3, 4 ]-1;         %  4 values  (y-axis)

% Map every row of T to indices in the above lists 
[normOK , normIdx]  = ismember(T.normSGM, normList);
[attnOK , attnIdx]  = ismember(T.norm   , shiftList);

% keep only the records that match both lists
idxGood = normOK & attnOK;
normIdx = normIdx(idxGood);
attnIdx = attnIdx(idxGood);

% Build a 2-D matrix with counts for every (attn , normSGM) combo
cnt = accumarray([attnIdx , normIdx], ...   %  row (y), column (x)
                 1, ...
                 [numel(shiftList) , numel(normList)], ...
                 @sum, 0);                   % fill missing combos with 0

% Draw the heat-map 
figure
imagesc(normList, shiftList, cnt);            % x-values, y-values, data
axis xy                                      % put 1,1 in bottom-left
xlabel('normSGM');
ylabel('normShift');
title('Number of jpg files per (normSGM, normShift)');
colormap(parula)                             % choose your favourite map
colorbar                                     % show colour scale
%% same as >> normSGM=T.normSGM; figure; histogram(normSGM)
figure;bar(sum(cnt), 'FaceColor','None');
xlabel('Size of suppression (S.D.)', 'FontSize', 14); 
xticklabels(num2str(normList'))
ax = gca; % Get current axes handle
ax.FontSize = 12; % Adjust font size for tick labels
ylabel('# sessions', 'FontSize', 14);
box off
%% same as >> norm=T.normSGM; figure; histogram(norm)
figure;bar(sum(cnt, 2), 'FaceColor','None');
xlabel('Length of normalization drift (pixel)', 'FontSize', 14); 
xticklabels(num2str(shiftList'))
ax = gca; % Get current axes handle
ax.FontSize = 12; % Adjust font size for tick labels
ylabel('# sessions', 'FontSize', 14);
box off