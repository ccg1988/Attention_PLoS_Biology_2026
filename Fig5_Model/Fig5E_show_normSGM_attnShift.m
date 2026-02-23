%Run this program after "data_extract.m"
clearvars -except T
%Prescribed axis values (order will be kept in the plot)
normList = [ 2  4  6  8 10 12 14 16 18 20 ];   % 10 values  (x-axis)
attnList = [ 1  2  3  4  6  8 10 12 ];         %  8 values  (y-axis)

%Map every row of T to indices in the above lists
[normOK , normIdx]  = ismember(T.normSGM, normList);
[attnOK , attnIdx]  = ismember(T.attn   , attnList);

% keep only the records that match both lists
idxGood = normOK & attnOK;
normIdx = normIdx(idxGood);
attnIdx = attnIdx(idxGood);

%Build a 2-D matrix with counts for every (attn , normSGM) combo
cnt = accumarray([attnIdx , normIdx], ...   %  row (y), column (x)
                 1, ...
                 [numel(attnList) , numel(normList)], ...
                 @sum, 0);                   % fill missing combos with 0

%Draw the heat-map
figure
imagesc(normList, attnList, cnt);            % x-values, y-values, data
axis xy                                      % put 1,1 in bottom-left
xlabel('normSGM'); ylabel('attn');
title('Number of jpg files per (normSGM, attn)');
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
%% same as >> attn=T.attn; figure; histogram(attn)
figure;bar(sum(cnt, 2), 'FaceColor','None');
xlabel('Length of attention drift (pixel)', 'FontSize', 14); 
xticklabels(num2str(attnList'))
ax = gca; % Get current axes handle
ax.FontSize = 12; % Adjust font size for tick labels
ylabel('# sessions', 'FontSize', 14);
box off