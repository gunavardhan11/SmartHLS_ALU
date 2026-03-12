set_device -family {PolarFire} -die {MPF300TS} -speed {-1}
read_verilog -mode system_verilog {C:\Users\I77500\HLS_Pedro\tests\ALU\work\hls_output\rtl\work_ALU.v}
set_top_level {ALU_top}
map_netlist
read_sdc {C:\Users\I77500\HLS_Pedro\tests\ALU\work\hls_output\synthesis\work.sdc}
check_constraints {C:\Users\I77500\HLS_Pedro\tests\ALU\work\hls_output\synthesis\work\constraint\synthesis_sdc_errors.log}
write_fdc {C:\Users\I77500\HLS_Pedro\tests\ALU\work\hls_output\synthesis\work\designer\ALU_top\synthesis.fdc}
