arg_list = argv();

%unpack arguments
h_order = str2num(arg_list{1});
v_order = str2num(arg_list{2});
imag_spkrs = eval(arg_list{3});
mixed_order_scheme = arg_list{4};
ordering_rule = 'ACN';
encoding_convention = 'N3D';
decoder_type = str2num(arg_list{5});
directions_path = arg_list{6};
match_type = arg_list{7};
out_path = arg_list{8};

[install_dir, ~, ~ ] = fileparts(mfilename('fullpath'));

install_dir = [install_dir '/../adt_initialize'];

run(install_dir);

C = ambi_channel_definitions(h_order, v_order, mixed_order_scheme, ordering_rule, encoding_convention);

S = ambi_mat2spkr_array(directions_path, 'AER', 'RRM');

[D, S, M, C, default_out_path] = ambi_run_allrad(S, C, imag_spkrs, [], false, mixed_order_scheme, false, decoder_type);

write_atk_yml(out_path, D, S, M, C, match_type, 'allrad', imag_spkrs, [], [])
