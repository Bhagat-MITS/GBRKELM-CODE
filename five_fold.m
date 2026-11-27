function five_fold_all(rootDir)
% FIVE_FOLD_ALL  5-fold split of every data file in the current directory
% (and in any subfolders). For each file it writes
% <folder>/fivefold_output/<name>-5-<t>tra.dat and ...tst.dat (t = 1..5).
% Compatible with older MATLAB versions.
%
% Usage:
%   five_fold_all                  % uses the current directory
%   five_fold_all('D:\datasets')

    % ---------------- settings ----------------
    K          = 5;
    pattern    = '*.dat';   % change to '*.mat', '*.csv', '*.txt', etc.
    stratCol   = [];        % [] = plain random folds; e.g. 5 = stratify by column 5
                            %      (stratified mode needs crossvalind / Statistics toolbox)
    trainDelim = ',';
    testDelim  = ' ';
    testFold   = [5 4 3 2 1];   % file t tests on fold testFold(t), trains on the rest
    outName    = 'fivefold_output';

    % ---------------- root folder ----------------
    if nargin < 1 || isempty(rootDir)
        rootDir = pwd;
    end
    if ~exist(rootDir, 'dir')
        error('Folder does not exist: %s', rootDir);
    end

    % ---------------- list folders (root + subfolders) ----------------
    p = genpath(rootDir);
    folders = regexp(p, pathsep, 'split');
    folders = folders(~cellfun('isempty', folders));
    keep = true(size(folders));
    for a = 1:numel(folders)
        if ~isempty(strfind(folders{a}, [filesep outName]))
            keep(a) = false;          % skip our own output folders
        end
    end
    folders = folders(keep);
    fprintf('Looking for %s in %d folder(s) under %s\n', pattern, numel(folders), rootDir);

    % ---------------- process each folder ----------------
    nOK = 0; nFail = 0;
    for L = 1:numel(folders)
        folder = folders{L};
        files = dir(fullfile(folder, pattern));
        files = files(~[files.isdir]);
        if isempty(files)
            continue
        end

        outDir = fullfile(folder, outName);
        if ~exist(outDir, 'dir'), mkdir(outDir); end
        fprintf('%s\n', folder);

        for i = 1:numel(files)
            try
                data = importdata(fullfile(folder, files(i).name));

                % importdata may return a struct (MAT files or text with headers)
                if isstruct(data)
                    if isfield(data, 'data')
                        data = data.data;
                    else
                        fn = fieldnames(data);
                        data = data.(fn{1});
                    end
                end
                if ~isnumeric(data)
                    warning('Skipping %s: data is not numeric (%s).', files(i).name, class(data));
                    continue
                end

                n = size(data, 1);
                if n < K
                    warning('Skipping %s: only %d rows.', files(i).name, n);
                    continue
                end

                % fold assignment
                if isempty(stratCol)
                    Indices = mod(randperm(n), K) + 1;      % random, near-equal folds
                    Indices = Indices(:);
                else
                    Indices = crossvalind('Kfold', data(:, stratCol), K);
                end

                fold = cell(1, K);
                for k = 1:K
                    fold{k} = data(Indices == k, :);
                end

                [~, D] = fileparts(files(i).name);
                for t = 1:K
                    trainData = vertcat(fold{setdiff(1:K, testFold(t))});
                    testData  = fold{testFold(t)};
                    dlmwrite(fullfile(outDir, sprintf('%s-5-%dtra.dat', D, t)), ...
                        trainData, 'delimiter', trainDelim, 'precision', '%.10g');
                    dlmwrite(fullfile(outDir, sprintf('%s-5-%dtst.dat', D, t)), ...
                        testData, 'delimiter', testDelim, 'precision', '%.10g');
                end
                nOK = nOK + 1;
                fprintf('   done: %s\n', files(i).name);

            catch err
                nFail = nFail + 1;
                fprintf(2, '   FAILED %s: %s\n', files(i).name, err.message);
            end
        end
    end

    fprintf('Finished. Files succeeded: %d, failed: %d\n', nOK, nFail);
end