%% script to initialize the toolbox

global adt

adt.install_dir = mfilename('fullpath');

[pathstr, name, ext] = fileparts(adt.install_dir);

addpath(fullfile(pathstr, 'matlab'));
addpath(fullfile(pathstr, 'examples'));
addpath(fullfile(pathstr, 'data'));
addpath(fullfile(pathstr, 'local'));

    

fprintf('\nADT initialized.\n')
    
