function run_five_fold_all(rootDir)
% RUN_FIVE_FOLD_ALL  Run five_fold in every leaf folder under rootDir.
%
% Usage:
%   run_five_fold_all                  % opens a folder picker
%   run_five_fold_all('D:\my\data')    % uses the given folder
%
% A leaf folder is a folder with no subfolders.

    % ---- choose root folder (works even if called with no arguments) ----
    if nargin < 1 || isempty(rootDir)
        rootDir = uigetdir(pwd, 'Select root folder');
        if isequal(rootDir, 0)
            disp('Cancelled.');
            return
        end
    end

    rootDir = char(rootDir);
    if ~isfolder(rootDir)
        error('Folder does not exist: %s', rootDir);
    end

    % ---- make sure five_fold can be found ----
    if isempty(which('five_fold'))
        error(['five_fold.m was not found on the MATLAB path. ' ...
               'Use addpath(''folder_containing_five_fold'') first.']);
    end

    % ---- find all leaf folders ----
    leafFolders = findLeafFolders(rootDir);
    fprintf('Found %d leaf folder(s) under %s\n', numel(leafFolders), rootDir);

    % ---- run five_fold in each ----
    startDir = pwd;
    returnToStart = onCleanup(@() cd(startDir));
    nOK = 0;
    nFail = 0;

    for k = 1:numel(leafFolders)
        folder = leafFolders{k};
        fprintf('[%d/%d] %s\n', k, numel(leafFolders), folder);
        try
            cd(folder);          % so relative output paths land in this folder
            five_fold(folder);
            nOK = nOK + 1;
        catch err
            nFail = nFail + 1;
            fprintf(2, '  FAILED: %s\n', getReport(err, 'extended', 'hyperlinks', 'off'));
        end
    end

    fprintf('Done. Succeeded: %d, Failed: %d\n', nOK, nFail);
end

function leaves = findLeafFolders(folder)
% Return a cell array of all folders under (and including) FOLDER that
% contain no subfolders.
    d = dir(folder);
    d = d([d.isdir] & ~ismember({d.name}, {'.', '..'}));

    if isempty(d)
        leaves = {folder};
        return
    end

    leaves = {};
    for i = 1:numel(d)
        leaves = [leaves, findLeafFolders(fullfile(folder, d(i).name))]; %#ok<AGROW>
    end
end