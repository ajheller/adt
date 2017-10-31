function [ outdir ] = ambi_dir( dir_name, create )
    
    if ~exist('create', 'var') || isempty(create)
        create = true;
    end
    
    switch dir_name
        case 'decoders'
            outdir = fullfile('..','decoders');
        case 'data'
            outdir = fullfile('..','data');
        case 'examples'
            outdir = fullfile('..','examples');
        case 'python'
            outdir = fullfile('..','python');
        case 'matlab'
            outdir = fullfile('..','matlab');
        case 'local'
            outdir = fullfile('..','local');
    end
    
    if ~exist(outdir,'dir')
        if create
            mkdir(outdir);
        else
            warning('%s directory does not exist: %s', dir_name, outdir);
        end
    end
end
