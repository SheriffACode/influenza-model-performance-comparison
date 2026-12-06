function run_comparison(model, distribution)
% Without arguments, run every model with all three observation assumptions.
% For a single example use run_comparison('GOM',1).
models = {'SEIR','GLM','RIC','GOM'};
errors = [0 1 3];
if nargin >= 1, models = {validatestring(model,models)}; end
if nargin >= 2
    assert(isscalar(distribution) && ismember(distribution,errors));
    errors = distribution;
end
origin = pwd;
restore = onCleanup(@() cd(origin));
cd(fullfile(fileparts(mfilename('fullpath')),'QuantDiffForecast'));
if ~exist('output','dir'), mkdir('output'); end
rng(1978);
for i = 1:numel(models)
    for e = errors
        config = sprintf('options_fit_%s_flu1978_dist1_%d',models{i},e);
        fprintf('Fitting %s, error code %d\n',models{i},e);
        % Hold the window at 14 for comparison with the archived score tables.
        Run_Fit_ODEModel(str2func(config),1,1,14);
    end
end
end
