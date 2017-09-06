%% script to initialize the toolbox

global adt

[install_dir, ~, ~ ] = fileparts(mfilename('fullpath'));
addpath(install_dir, 'matlab');
for d = {'examples', 'data', 'local'}
    addpath(ambi_dir(d{1}));
end


adt.install_dir = install_dir;
adt.matlab_version = ver();
adt.version = '1.2';

adt.do_plots = ~inOctave();
adt.channel_order = 'acn';
adt.channel_normalization = 'sn3d';
adt.mixed_order_scheme = 'HV';
adt.decoder_dir = ambi_dir('decoders');

if exist('local_defaults', 'file')
    adt_initialize_local();
end

clear d install_dir
fprintf('\nADT initialized.\n')
    
