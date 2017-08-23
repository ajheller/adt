%% script to initialize the toolbox

global adt

[install_dir, ~, ~ ] = fileparts(mfilename('fullpath'));

adt.install_dir = install_dir;
adt.version = ver();

adt.do_plots = ~inOctave();
adt.channel_order = [];
adt.channel_normalization = [];
adt.mixed_order_scheme = [];
adt.decoder_dir = [];

addpath(fullfile(install_dir, 'matlab'));
addpath(fullfile(install_dir, 'examples'));
addpath(fullfile(install_dir, 'data'));
addpath(fullfile(install_dir, 'local'));

if exist('local_defaults', 'file')
    local_defaults();
end

    
fprintf('\nADT initialized.\n')
    
