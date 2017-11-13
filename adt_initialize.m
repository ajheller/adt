%% script to initialize the toolbox

global adt

[install_dir, ~, ~ ] = fileparts(mfilename('fullpath'));
adt.install_dir = install_dir;

addpath(install_dir, 'matlab');
for d = {'examples', 'data', 'local'}
    addpath(ambi_dir(d{1}));
end

adt.matlab_version = ver();
adt.version = '1.2';

adt.do_plots = ~inOctave();
adt.channel_order = 'acn';
adt.channel_normalization = 'sn3d';
adt.mixed_order_scheme = 'HV';
adt.decoder_dir = ambi_dir('decoders');
adt.channel_name_format = '%d.%d%c';

if exist('adt_initialize_local.m', 'file')
    fprintf('\nRunning local initializations.\n')
    adt_initialize_local; % octave gets an error if () here.
end

clear d install_dir
fprintf('\nADT initialized.\n')
    
