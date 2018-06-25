function [S, S_imag] = iem_allrad_import(path, name)
    %UNTITLED Summary of this function goes here
    %   Detailed explanation goes here
    
    %% defaults
    if ~exist('name', 'var') || isempty(name)
        [~, name, ~] = fileparts(path);
    end
    
    if ~exist('loadjson', 'file')
        addpath('matlab/jsonlab-1.5');
    end
    
    %j = jsondecode(fileread(path));
    j = loadjson(path, 'SimplifyCell', true);
    
    L = j.LoudspeakerLayout.Loudspeakers;
    
    A = [[L(:).Azimuth]', [L(:).Elevation]', [L(:).Radius]'];
    
    L_imag = [L(:).IsImaginary];
    
    A_real = A(~L_imag, :);
    A_imag = A(L_imag, :);
    
    ids = arrayfun(@(i)sprintf('S%02i', i), [L(:).Channel],...
            'UniformOutput', false);
    
    S = ambi_mat2spkr_array(A_real, 'AER', 'DDM', name, ids(~L_imag));
    S_imag = ambi_mat2spkr_array(A_imag, 'AER', 'DDM', [name '_imag'], ...
        ids(L_imag));
   
end

