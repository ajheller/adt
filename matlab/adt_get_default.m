function value = adt_get_default(key, default)
    %UNTITLED Summary of this function goes here
    %   Detailed explanation goes here
    global adt
    
    if isfield(adt, key)
        value = adt.(key);
    else
        value = default;
    end
end

