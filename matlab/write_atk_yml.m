function [] = write_atk_yml( filename, D, S, M, C )
    %UNTITLED Summary of this function goes here
    %   Detailed explanation goes here

    Gamma = ones(size(0:max(C.v_order,C.h_order)));

    %% argument defaults
    if isempty(filename)
        fid.empty = 1; % write to console
    else
        [fid.basic,msg] = fopen([filename '-basic.yml'],'w');
        [fid.rEmax,msg] = fopen([filename '-rEmax.yml'],'w');
        [fid.in_phase,msg] = fopen([filename '-in_phase.yml'],'w');
        fid.empty = 0;
        if msg
            error([msg ': ' filename]);
        end
    end

    if false %C.h_order >= 3 || C.v_order >= 3
        warning('The ambiX decoder plugin is limited to 3rd order');
    end

    fprintf('Writing yml config to: %s\n', filename);


    %% header
    fn = fieldnames(fid);
    for k=1:numel(fn)
        fprintf(fid.(fn{k}), 'type : ''decoder''\n\n');
        fprintf(fid.(fn{k}), 'kind : ''dirs''\n\n');
        fprintf(fid.(fn{k}), 'set : ''HOA3''\n\n');
        fprintf(fid.(fn{k}), 'directions : [\n');
        write_dirs(fid.(fn{k}), S);
        fprintf(fid.(fn{k}), ']\n\n');
        fprintf(fid.(fn{k}), 'matrix : [\n');
    end
    switch D.decoder_type  %#ok<UNRCH>
        case { 2, 3 }
            write_rows(fid.rEmax, ambi_apply_gamma(M.hf, Gamma, C));
            fprintf(fid.rEmax, ']');
            write_rows(fid.basic, M.lf);
            fprintf(fid.basic, ']');
            write_rows(fid.in_phase, ambi_apply_gamma(M.lf, ...
                ambi_in_phase_gains(C, S), C));
            fprintf(fid.in_phase, ']');
        case {1}
            write_rows(fid.rEmax, ambi_apply_gamma(M, Gamma, C));
            fprintf(fid.rEmax, ']');
            write_rows(fid.in_phase, ambi_apply_gamma(M, ...
                ambi_in_phase_gains(C, S), C));
            fprintf(fid.in_phase, ']');
        case {4}
            write_rows(fid.in_phase, ambi_apply_gamma(M, ...
                ambi_in_phase_gains(C, S), C));
                fprintf(fid.in_phase, ']');
        otherwise
            error('unknown decoder type %d', D.decoder_type)
    end
    %% clean up
    if fid.empty ~=1
        fclose(fid.rEmax);
        fclose(fid.basic);
        fclose(fid.in_phase);
    end
end

function write_rows(thisfid, M)
    for i = 1:size(M,1)
        fprintf(thisfid, '[');
        fprintf(thisfid, '% f, ', M(i,:));
        fprintf(thisfid, '],\n');
    end
end

function write_dirs(thisfid, thisS)
    for i = 1:length(thisS.id)
        fprintf(thisfid, '[');
        fprintf(thisfid, '% f, ', thisS.az(i));
        fprintf(thisfid, '% f', thisS.el(i));
        fprintf(thisfid, '],\n');
    end
end
