function [ D ] = run_brh_spring2017( order )
    %UNTITLED4 Summary of this function goes here
    %   Detailed explanation goes here
    
    if ~exist('order', 'var') || isempty(order)
        order = 6;
    end
    
    C = ambi_channel_definitions(order, order, [], 'acn', 'sn3d');
    %C = ambi_channel_definitions(3, 3, [], 'fuma', 'fuma');
    S = speakers_brh_spring2017();
    
    %D = ambi_run_allrad(S,C,[],[],[],[],[],[])
    [D,S,M,C] = ambi_run_allrad(S, C, [0,0,-1], [], true);
    
    D.C = C; D.S = S; 
    
   if isfield(M, 'hf')
       Mx = M.hf;
   else
       Mx =M;
   end
    
    %x = ambi_optimize_matrix2(Mx,C,S);
    
    %ambi_plot_rE(S,[],x,C)
    
end

