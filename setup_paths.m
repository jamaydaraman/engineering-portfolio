function setup_paths()
%SETUP_PATHS Add this repo's shared MATLAB functions to the path.
%   Works on any computer: it finds the repo from this file's own location.
%   Run once per computer, then run savepath to keep it across restarts.

root = fileparts(mfilename('fullpath'));
funcDir = fullfile(root, 'numerical-methods', 'matlab', 'functions');
addpath(funcDir);
fprintf('Added to MATLAB path: %s\n', funcDir);
end
