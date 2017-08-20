%% script to initialize the toolbox

global adt

adt.install_dir = mfilename('fullpath');
adt.version = ver();

adt.do_plots = ~inOctave();
adt.channel_order = [];
adt.channel_normalization = [];
adt.mixed_order_scheme = [];
adt.decoder_dir = [];

[pathstr, name, ext] = fileparts(adt.install_dir);

addpath(fullfile(pathstr, 'matlab'));
addpath(fullfile(pathstr, 'examples'));
addpath(fullfile(pathstr, 'data'));
addpath(fullfile(pathstr, 'local'));

if exist('local_defaults', 'file')
    local_defaults();
end

    
fprintf('\nADT initialized.\n')
    
