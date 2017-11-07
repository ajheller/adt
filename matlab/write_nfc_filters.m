function [] = write_nfc_filters(max_degree)
    %UNTITLED Summary of this function goes here
    %   Detailed explanation goes here
    
    if ~exist('max_degree', 'var') || isempty(max_degree)
        max_degree = 10;
    end
    for l = 1:max_degree
        [p,f,r] = BesselPoly(l);
        
        % plot the roots
        if false
            plot(real(r), imag(r), 'o');
            axis equal
        end
        
        fprintf('nfcn(%d, radius) = \n', l);
        for i = 1:length(f)
            a = f{i};
            switch length(a)
                case 3
                    fprintf('\t nfc2x(radius, %.15g, %.15g)', a(2), a(3));
                case 2
                    fprintf('\t nfc1x(radius, %.15g)', a(2));
            end
            if i < length(f)
                fprintf(' :\n');
            else
                fprintf(';\n\n');
            end
        end
    end
end

