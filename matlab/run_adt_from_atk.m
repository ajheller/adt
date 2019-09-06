arg_list = argv();

%unpack arguments
h_order = str2num(arg_list{1});
v_order = str2num(arg_list{2});
mixed_order_scheme = arg_list{3};
ordering_rule = arg_list{4};
encoding_convention = arg_list{5};
directions_path = arg_list{6};
decoder_type = arg_list{7};
out_path = arg_list{8};
[install_dir, ~, ~ ] = fileparts(mfilename('fullpath'));

install_dir = [install_dir '/../adt_initialize'];

run(install_dir);

C = ambi_channel_definitions(h_order, v_order, mixed_order_scheme, ordering_rule, encoding_convention);

S = ambi_mat2spkr_array(directions_path, 'AER', 'RRM')

switch decoder_type
  case {'allrad'}
      [D, S, M, C, out_path] = ambi_run_allrad(S, C, [], out_path);
  case {'pinv'}
      [D, S, M, C, out_path] = ambi_run_pinv(S, C, [], out_path);
  case {'SSF'}
      [D, Spkr, M, C] = ambi_run_SSF(S, C, [], out_path);
end

write_atk_yml(out_path, D, S, M, C)
