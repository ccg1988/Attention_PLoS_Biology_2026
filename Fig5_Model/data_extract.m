clear; clc; close all
rootDir = '.\HyperPara';
% regular expression that matches the folder name  run<number><space>seed<number>
exprFolder = 'run(\d+)\sseed(\d+)';

% regular expression that matches the file name
% normSGM_<n>_norm_<n>_attn_<n>_attnSmall_<n>_ratio_<n or n.n>
exprFile   = ['normSGM_(\d+)' ...      % 1  normSGM
              '_norm_(\d+)'  ...       % 2  norm
              '_attn_(\d+)'  ...       % 3  attn
              '_attnSmall_(\d+)' ...   % 4  attnSmall
              '_ratio_([\d\.]+)'];     % 5  ratio  (may be non-integer)

% Main loop over the sub-folders
folders = dir(fullfile(rootDir,'run* seed*'));   % only things that start with run
rec     = [];                                    % structure that will be converted to table
k       = 0;                                     % counter of records

for f = 1:numel(folders)
    if ~folders(f).isdir,  continue,  end        % ignore files
    
    % --- run and seed numbers from the folder name
    RS = regexp(folders(f).name,exprFolder,'tokens','once');
    if isempty(RS),  continue,  end               % something is wrong with the name
    
    runNo  = str2double(RS{1});
    seedNo = str2double(RS{2});
    
    % --- all jpg files in this folder
    jpgFiles = dir(fullfile(rootDir,folders(f).name,'*.jpg'));
    
    for j = 1:numel(jpgFiles)
        [~,fname,~] = fileparts(jpgFiles(j).name);   % strip extension
        
        T = regexp(fname,exprFile,'tokens','once');
        if isempty(T)              % file does not obey the pattern
            warning('Skip file %s – name does not match the pattern.',jpgFiles(j).name);
            continue
        end
        
        % store one row of data
        k = k + 1;
        rec(k).Run       = runNo;
        rec(k).Seed      = seedNo;
        rec(k).normSGM   = str2double(T{1});
        rec(k).norm      = str2double(T{2});
        rec(k).attn      = str2double(T{3});
        rec(k).attnSmall = str2double(T{4});
        rec(k).ratio     = str2double(T{5});
    end
end

% Convert the structure to a convenient table
T = struct2table(rec);