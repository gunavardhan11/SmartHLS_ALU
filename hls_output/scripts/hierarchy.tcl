add wave -hex -group "ALU_top" -group "ports"  {*}[lsort [find nets -ports [lindex [find instances -bydu ALU_top] 0]/*]]
add wave -hex -group "ALU_top" -group "ALU" -group "ports"  {*}[lsort [find nets -ports [lindex [find instances -r /ALU_inst] 0]/*]]
