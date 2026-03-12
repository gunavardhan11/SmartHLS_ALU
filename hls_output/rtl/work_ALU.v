// ----------------------------------------------------------------------------
// Smart High-Level Synthesis Tool Version 2025.1
// Copyright (c) 2015-2025 Microchip Technology Inc. All Rights Reserved.
// For support, please visit https://onlinedocs.microchip.com/v2/keyword-lookup?keyword=techsupport&redirect=true&version=latest.
// Date: Fri Feb  6 13:25:59 2026
// ----------------------------------------------------------------------------
`define MEMORY_CONTROLLER_ADDR_SIZE 32
//
// NOTE:// If you take this code outside the SmartHLS directory structure
// into your own, then you should adjust this constant accordingly.
// E.g. for simulation on Modelsim:
//		vlog +define+MEM_INIT_DIR=/path/to/rtl/mem_init/ work.v  ...
//
`ifndef MEM_INIT_DIR
`define MEM_INIT_DIR "../hdl/"
`endif


`timescale 1 ns / 1 ns
module ALU_top
(
	clk,
	reset,
	start,
	ready,
	finish,
	a_clken,
	a_read_en_a,
	a_address_a,
	a_read_data_a,
	a_read_en_b,
	a_address_b,
	a_read_data_b,
	b_clken,
	b_read_en_a,
	b_address_a,
	b_read_data_a,
	b_read_en_b,
	b_address_b,
	b_read_data_b,
	result_clken,
	result_write_en_a,
	result_write_data_a,
	result_read_en_a,
	result_address_a,
	result_read_data_a,
	result_write_en_b,
	result_write_data_b,
	result_read_en_b,
	result_address_b,
	result_read_data_b
);

input  clk;
input  reset;
input  start;
output reg  ready;
output reg  finish;
output reg  a_clken;
output reg  a_read_en_a;
output reg [6:0] a_address_a;
input [31:0] a_read_data_a;
output reg  a_read_en_b;
output reg [6:0] a_address_b;
input [31:0] a_read_data_b;
output reg  b_clken;
output reg  b_read_en_a;
output reg [6:0] b_address_a;
input [31:0] b_read_data_a;
output reg  b_read_en_b;
output reg [6:0] b_address_b;
input [31:0] b_read_data_b;
output reg  result_clken;
output reg  result_write_en_a;
output reg [63:0] result_write_data_a;
output reg  result_read_en_a;
output reg [6:0] result_address_a;
input [63:0] result_read_data_a;
output reg  result_write_en_b;
output reg [63:0] result_write_data_b;
output reg  result_read_en_b;
output reg [6:0] result_address_b;
input [63:0] result_read_data_b;
reg  ALU_inst_clk;
reg  ALU_inst_reset;
reg  ALU_inst_start;
wire  ALU_inst_ready;
wire  ALU_inst_finish;
wire  ALU_inst_a_clken;
wire  ALU_inst_a_read_en_a;
wire [6:0] ALU_inst_a_address_a;
reg [31:0] ALU_inst_a_read_data_a;
wire  ALU_inst_a_read_en_b;
wire [6:0] ALU_inst_a_address_b;
reg [31:0] ALU_inst_a_read_data_b;
wire  ALU_inst_b_clken;
wire  ALU_inst_b_read_en_a;
wire [6:0] ALU_inst_b_address_a;
reg [31:0] ALU_inst_b_read_data_a;
wire  ALU_inst_b_read_en_b;
wire [6:0] ALU_inst_b_address_b;
reg [31:0] ALU_inst_b_read_data_b;
wire  ALU_inst_result_clken;
wire  ALU_inst_result_write_en_a;
wire [63:0] ALU_inst_result_write_data_a;
wire  ALU_inst_result_read_en_a;
wire [6:0] ALU_inst_result_address_a;
reg [63:0] ALU_inst_result_read_data_a;
wire  ALU_inst_result_write_en_b;
wire [63:0] ALU_inst_result_write_data_b;
wire  ALU_inst_result_read_en_b;
wire [6:0] ALU_inst_result_address_b;
reg [63:0] ALU_inst_result_read_data_b;
reg  ALU_inst_finish_reg;


ALU_ALU ALU_inst (
	.clk (ALU_inst_clk),
	.reset (ALU_inst_reset),
	.start (ALU_inst_start),
	.ready (ALU_inst_ready),
	.finish (ALU_inst_finish),
	.a_clken (ALU_inst_a_clken),
	.a_read_en_a (ALU_inst_a_read_en_a),
	.a_address_a (ALU_inst_a_address_a),
	.a_read_data_a (ALU_inst_a_read_data_a),
	.a_read_en_b (ALU_inst_a_read_en_b),
	.a_address_b (ALU_inst_a_address_b),
	.a_read_data_b (ALU_inst_a_read_data_b),
	.b_clken (ALU_inst_b_clken),
	.b_read_en_a (ALU_inst_b_read_en_a),
	.b_address_a (ALU_inst_b_address_a),
	.b_read_data_a (ALU_inst_b_read_data_a),
	.b_read_en_b (ALU_inst_b_read_en_b),
	.b_address_b (ALU_inst_b_address_b),
	.b_read_data_b (ALU_inst_b_read_data_b),
	.result_clken (ALU_inst_result_clken),
	.result_write_en_a (ALU_inst_result_write_en_a),
	.result_write_data_a (ALU_inst_result_write_data_a),
	.result_read_en_a (ALU_inst_result_read_en_a),
	.result_address_a (ALU_inst_result_address_a),
	.result_read_data_a (ALU_inst_result_read_data_a),
	.result_write_en_b (ALU_inst_result_write_en_b),
	.result_write_data_b (ALU_inst_result_write_data_b),
	.result_read_en_b (ALU_inst_result_read_en_b),
	.result_address_b (ALU_inst_result_address_b),
	.result_read_data_b (ALU_inst_result_read_data_b)
);



always @(*) begin
	ALU_inst_clk = clk;
end
always @(*) begin
	ALU_inst_reset = reset;
end
always @(*) begin
	ALU_inst_start = start;
end
always @(*) begin
	ALU_inst_a_read_data_a = a_read_data_a;
end
always @(*) begin
	ALU_inst_a_read_data_b = a_read_data_b;
end
always @(*) begin
	ALU_inst_b_read_data_a = b_read_data_a;
end
always @(*) begin
	ALU_inst_b_read_data_b = b_read_data_b;
end
always @(*) begin
	ALU_inst_result_read_data_a = result_read_data_a;
end
always @(*) begin
	ALU_inst_result_read_data_b = result_read_data_b;
end
always @(posedge clk) begin
	if ((reset | ALU_inst_start)) begin
		ALU_inst_finish_reg <= 1'd0;
	end
	if (ALU_inst_finish) begin
		ALU_inst_finish_reg <= 1'd1;
	end
end
always @(*) begin
	ready = ALU_inst_ready;
end
always @(*) begin
	finish = ALU_inst_finish;
end
always @(*) begin
	a_clken = ALU_inst_a_clken;
end
always @(*) begin
	a_read_en_a = ALU_inst_a_read_en_a;
end
always @(*) begin
	a_address_a = ALU_inst_a_address_a;
end
always @(*) begin
	a_read_en_b = ALU_inst_a_read_en_b;
end
always @(*) begin
	a_address_b = ALU_inst_a_address_b;
end
always @(*) begin
	b_clken = ALU_inst_b_clken;
end
always @(*) begin
	b_read_en_a = ALU_inst_b_read_en_a;
end
always @(*) begin
	b_address_a = ALU_inst_b_address_a;
end
always @(*) begin
	b_read_en_b = ALU_inst_b_read_en_b;
end
always @(*) begin
	b_address_b = ALU_inst_b_address_b;
end
always @(*) begin
	result_clken = ALU_inst_result_clken;
end
always @(*) begin
	result_write_en_a = ALU_inst_result_write_en_a;
end
always @(*) begin
	result_write_data_a = ALU_inst_result_write_data_a;
end
always @(*) begin
	result_read_en_a = ALU_inst_result_read_en_a;
end
always @(*) begin
	result_address_a = ALU_inst_result_address_a;
end
always @(*) begin
	result_write_en_b = ALU_inst_result_write_en_b;
end
always @(*) begin
	result_write_data_b = ALU_inst_result_write_data_b;
end
always @(*) begin
	result_read_en_b = ALU_inst_result_read_en_b;
end
always @(*) begin
	result_address_b = ALU_inst_result_address_b;
end

endmodule

`timescale 1 ns / 1 ns
module ALU_ALU
(
	clk,
	reset,
	start,
	ready,
	finish,
	a_clken,
	a_read_en_a,
	a_address_a,
	a_read_data_a,
	a_read_en_b,
	a_address_b,
	a_read_data_b,
	b_clken,
	b_read_en_a,
	b_address_a,
	b_read_data_a,
	b_read_en_b,
	b_address_b,
	b_read_data_b,
	result_clken,
	result_write_en_a,
	result_write_data_a,
	result_read_en_a,
	result_address_a,
	result_read_data_a,
	result_write_en_b,
	result_write_data_b,
	result_read_en_b,
	result_address_b,
	result_read_data_b
);

parameter [1:0] LEGUP_0 = 2'd0;
parameter [1:0] LEGUP_F_ALU_BB_1_1 = 2'd1;
parameter [1:0] LEGUP_pipeline_wait_for_loop_alu_cpp_24_5_2 = 2'd2;

input  clk;
input  reset;
input  start;
output reg  ready;
output reg  finish;
output reg  a_clken;
output reg  a_read_en_a;
output reg [6:0] a_address_a;
input [31:0] a_read_data_a;
output  a_read_en_b;
output [6:0] a_address_b;
input [31:0] a_read_data_b;
output reg  b_clken;
output reg  b_read_en_a;
output reg [6:0] b_address_a;
input [31:0] b_read_data_a;
output  b_read_en_b;
output [6:0] b_address_b;
input [31:0] b_read_data_b;
output reg  result_clken;
output reg  result_write_en_a;
output reg [63:0] result_write_data_a;
output  result_read_en_a;
output reg [6:0] result_address_a;
input [63:0] result_read_data_a;
output  result_write_en_b;
output [63:0] result_write_data_b;
output  result_read_en_b;
output [6:0] result_address_b;
input [63:0] result_read_data_b;
reg [1:0] cur_state/* synthesis syn_encoding="onehot" */;
reg [1:0] next_state;
wire  fsm_stall;
reg [`MEMORY_CONTROLLER_ADDR_SIZE-1:0] ALU_BB_2_addr;
reg [31:0] ALU_BB_2_load;
reg [14:0] ALU_BB_2_bit_select1;
reg [16:0] ALU_BB_2_bit_select2;
reg [`MEMORY_CONTROLLER_ADDR_SIZE-1:0] ALU_BB_2_addr3;
reg [31:0] ALU_BB_2_load4;
reg [14:0] ALU_BB_2_bit_select5;
reg [16:0] ALU_BB_2_bit_select6;
reg [31:0] ALU_BB_2_add;
reg [14:0] ALU_BB_2_bit_concat7;
reg [14:0] ALU_BB_2_bit_concat8;
reg [16:0] ALU_BB_2_bit_concat9;
reg [16:0] ALU_BB_2_bit_concat10;
reg [31:0] ALU_BB_2_mul;
reg [31:0] ALU_BB_2_mul11;
reg [14:0] ALU_BB_2_bit_select;
reg [31:0] ALU_BB_2_mul12;
reg [14:0] ALU_BB_2_bit_select13;
reg [31:0] ALU_BB_2_bit_concat14;
reg [31:0] ALU_BB_2_add15;
reg [31:0] ALU_BB_2_bit_concat16;
reg [31:0] ALU_BB_2_add17;
reg [`MEMORY_CONTROLLER_ADDR_SIZE-1:0] ALU_BB_2_addr18;
reg [63:0] ALU_BB_2_bit_concat;
reg  for_loop_alu_cpp_24_5_valid_bit_0;
wire  for_loop_alu_cpp_24_5_state_stall_0;
reg  for_loop_alu_cpp_24_5_state_enable_0;
reg  for_loop_alu_cpp_24_5_valid_bit_1;
wire  for_loop_alu_cpp_24_5_state_stall_1;
reg  for_loop_alu_cpp_24_5_state_enable_1;
reg  for_loop_alu_cpp_24_5_valid_bit_2;
wire  for_loop_alu_cpp_24_5_state_stall_2;
reg  for_loop_alu_cpp_24_5_state_enable_2;
reg  for_loop_alu_cpp_24_5_valid_bit_3;
wire  for_loop_alu_cpp_24_5_state_stall_3;
reg  for_loop_alu_cpp_24_5_state_enable_3;
reg  for_loop_alu_cpp_24_5_II_counter;
reg  for_loop_alu_cpp_24_5_start;
reg  for_loop_alu_cpp_24_5_activate_pipeline;
reg [31:0] ALU_BB_2_add_reg_stage2;
reg [`MEMORY_CONTROLLER_ADDR_SIZE-1:0] ALU_BB_2_addr18_reg_stage1;
reg [`MEMORY_CONTROLLER_ADDR_SIZE-1:0] ALU_BB_2_addr18_reg_stage2;
reg [6:0] for_loop_alu_cpp_24_5_inductionVar_stage0;
reg  for_loop_alu_cpp_24_5_pipeline_exit_cond;
reg  for_loop_alu_cpp_24_5_active;
reg  for_loop_alu_cpp_24_5_begin_pipeline;
reg  for_loop_alu_cpp_24_5_epilogue;
reg  for_loop_alu_cpp_24_5_pipeline_finish;
reg  for_loop_alu_cpp_24_5_pipeline_finishing;
reg  for_loop_alu_cpp_24_5_only_last_stage_enabled;
reg [2:0] for_loop_alu_cpp_24_5_num_active_iterations;
reg  for_loop_alu_cpp_24_5_inserting_new_iteration;
reg  for_loop_alu_cpp_24_5_pipeline_finish_reg;
reg [31:0] a_read_data_wire_a;
reg  a_clken_pipeline_cond;
reg [31:0] b_read_data_wire_a;
reg  b_clken_pipeline_cond;
wire [16:0] ALU_BB_2_bit_concat7_bit_select_operand_0;
wire [16:0] ALU_BB_2_bit_concat8_bit_select_operand_0;
wire [14:0] ALU_BB_2_bit_concat9_bit_select_operand_0;
wire [14:0] ALU_BB_2_bit_concat10_bit_select_operand_0;
reg  legup_mult_unsigned_17_17_1_0_clock;
reg  legup_mult_unsigned_17_17_1_0_aclr;
reg  legup_mult_unsigned_17_17_1_0_clken;
reg [16:0] legup_mult_unsigned_17_17_1_0_dataa;
reg [16:0] legup_mult_unsigned_17_17_1_0_datab;
wire [33:0] legup_mult_unsigned_17_17_1_0_result;
reg [33:0] legup_mult_ALU_BB_2_mul_out_actual;
reg [31:0] legup_mult_ALU_BB_2_mul_out;
reg  legup_mult_ALU_BB_2_mul_en;
reg  legup_mult_ALU_BB_2_mul_en_pipeline_cond;
reg  legup_mult_unsigned_17_15_1_1_clock;
reg  legup_mult_unsigned_17_15_1_1_aclr;
reg  legup_mult_unsigned_17_15_1_1_clken;
reg [16:0] legup_mult_unsigned_17_15_1_1_dataa;
reg [14:0] legup_mult_unsigned_17_15_1_1_datab;
wire [31:0] legup_mult_unsigned_17_15_1_1_result;
reg [31:0] legup_mult_ALU_BB_2_mul11_out_actual;
reg [31:0] legup_mult_ALU_BB_2_mul11_out;
reg  legup_mult_ALU_BB_2_mul11_en;
reg  legup_mult_ALU_BB_2_mul11_en_pipeline_cond;
reg  legup_mult_unsigned_15_17_1_2_clock;
reg  legup_mult_unsigned_15_17_1_2_aclr;
reg  legup_mult_unsigned_15_17_1_2_clken;
reg [14:0] legup_mult_unsigned_15_17_1_2_dataa;
reg [16:0] legup_mult_unsigned_15_17_1_2_datab;
wire [31:0] legup_mult_unsigned_15_17_1_2_result;
reg [31:0] legup_mult_ALU_BB_2_mul12_out_actual;
reg [31:0] legup_mult_ALU_BB_2_mul12_out;
reg  legup_mult_ALU_BB_2_mul12_en;
reg  legup_mult_ALU_BB_2_mul12_en_pipeline_cond;
wire [16:0] ALU_BB_2_bit_concat14_bit_select_operand_2;
wire [16:0] ALU_BB_2_bit_concat16_bit_select_operand_2;
reg  result_clken_pipeline_cond;

/*   %mul = mul i32 %bit_concat9, %bit_concat10, !dbg !2406, !MSB !2401, !LSB !2390, !ExtendFrom !2401, !legup.pipeline.avail_time !2407, !legup.pipeline.start_time !2393, !legup.pipeline.stage !2393*/
ALU_legup_mult legup_mult_unsigned_17_17_1_0 (
	.clock (legup_mult_unsigned_17_17_1_0_clock),
	.aclr (legup_mult_unsigned_17_17_1_0_aclr),
	.clken (legup_mult_unsigned_17_17_1_0_clken),
	.dataa (legup_mult_unsigned_17_17_1_0_dataa),
	.datab (legup_mult_unsigned_17_17_1_0_datab),
	.result (legup_mult_unsigned_17_17_1_0_result)
);

defparam
	legup_mult_unsigned_17_17_1_0.widtha = 17,
	legup_mult_unsigned_17_17_1_0.widthb = 17,
	legup_mult_unsigned_17_17_1_0.widthp = 34,
	legup_mult_unsigned_17_17_1_0.pipeline = 1,
	legup_mult_unsigned_17_17_1_0.representation = "UNSIGNED";

/*   %mul11 = mul nuw i32 %bit_concat9, %bit_concat8, !dbg !2406, !MSB !2401, !LSB !2390, !ExtendFrom !2401, !legup.pipeline.avail_time !2407, !legup.pipeline.start_time !2393, !legup.pipeline.stage !2393*/
ALU_legup_mult legup_mult_unsigned_17_15_1_1 (
	.clock (legup_mult_unsigned_17_15_1_1_clock),
	.aclr (legup_mult_unsigned_17_15_1_1_aclr),
	.clken (legup_mult_unsigned_17_15_1_1_clken),
	.dataa (legup_mult_unsigned_17_15_1_1_dataa),
	.datab (legup_mult_unsigned_17_15_1_1_datab),
	.result (legup_mult_unsigned_17_15_1_1_result)
);

defparam
	legup_mult_unsigned_17_15_1_1.widtha = 17,
	legup_mult_unsigned_17_15_1_1.widthb = 15,
	legup_mult_unsigned_17_15_1_1.widthp = 32,
	legup_mult_unsigned_17_15_1_1.pipeline = 1,
	legup_mult_unsigned_17_15_1_1.representation = "UNSIGNED";

/*   %mul12 = mul nuw i32 %bit_concat7, %bit_concat10, !dbg !2406, !MSB !2401, !LSB !2390, !ExtendFrom !2401, !legup.pipeline.avail_time !2407, !legup.pipeline.start_time !2393, !legup.pipeline.stage !2393*/
ALU_legup_mult legup_mult_unsigned_15_17_1_2 (
	.clock (legup_mult_unsigned_15_17_1_2_clock),
	.aclr (legup_mult_unsigned_15_17_1_2_aclr),
	.clken (legup_mult_unsigned_15_17_1_2_clken),
	.dataa (legup_mult_unsigned_15_17_1_2_dataa),
	.datab (legup_mult_unsigned_15_17_1_2_datab),
	.result (legup_mult_unsigned_15_17_1_2_result)
);

defparam
	legup_mult_unsigned_15_17_1_2.widtha = 15,
	legup_mult_unsigned_15_17_1_2.widthb = 17,
	legup_mult_unsigned_15_17_1_2.widthp = 32,
	legup_mult_unsigned_15_17_1_2.pipeline = 1,
	legup_mult_unsigned_15_17_1_2.representation = "UNSIGNED";


always @(posedge clk) begin
if (reset == 1'b1)
	cur_state <= LEGUP_0;
else if (!fsm_stall)
	cur_state <= next_state;
end

always @(*)
begin
next_state = cur_state;
case(cur_state)  /* synthesis parallel_case */
LEGUP_0:
	if ((start == 1'd1))
		next_state = LEGUP_pipeline_wait_for_loop_alu_cpp_24_5_2;
LEGUP_F_ALU_BB_1_1:
		next_state = LEGUP_0;
LEGUP_pipeline_wait_for_loop_alu_cpp_24_5_2:
	if ((for_loop_alu_cpp_24_5_pipeline_finish == 1'd1))
		next_state = LEGUP_F_ALU_BB_1_1;
default:
	next_state = 2'bX;
endcase

end
assign fsm_stall = 1'd0;
always @(*) begin
		ALU_BB_2_addr = (0 + (4 * {25'd0,for_loop_alu_cpp_24_5_inductionVar_stage0}));
end
always @(*) begin
		ALU_BB_2_load = a_read_data_wire_a;
end
always @(*) begin
		ALU_BB_2_bit_select1 = ALU_BB_2_load[31:17];
end
always @(*) begin
		ALU_BB_2_bit_select2 = ALU_BB_2_load[16:0];
end
always @(*) begin
		ALU_BB_2_addr3 = (0 + (4 * {25'd0,for_loop_alu_cpp_24_5_inductionVar_stage0}));
end
always @(*) begin
		ALU_BB_2_load4 = b_read_data_wire_a;
end
always @(*) begin
		ALU_BB_2_bit_select5 = ALU_BB_2_load4[31:17];
end
always @(*) begin
		ALU_BB_2_bit_select6 = ALU_BB_2_load4[16:0];
end
always @(*) begin
		ALU_BB_2_add = (ALU_BB_2_load4 + ALU_BB_2_load);
end
always @(*) begin
		ALU_BB_2_bit_concat7 = {ALU_BB_2_bit_concat7_bit_select_operand_0[16:0], ALU_BB_2_bit_select5[14:0]};
end
always @(*) begin
		ALU_BB_2_bit_concat8 = {ALU_BB_2_bit_concat8_bit_select_operand_0[16:0], ALU_BB_2_bit_select1[14:0]};
end
always @(*) begin
		ALU_BB_2_bit_concat9 = {ALU_BB_2_bit_concat9_bit_select_operand_0[14:0], ALU_BB_2_bit_select6[16:0]};
end
always @(*) begin
		ALU_BB_2_bit_concat10 = {ALU_BB_2_bit_concat10_bit_select_operand_0[14:0], ALU_BB_2_bit_select2[16:0]};
end
always @(*) begin
	ALU_BB_2_mul = legup_mult_ALU_BB_2_mul_out;
end
always @(*) begin
	ALU_BB_2_mul11 = legup_mult_ALU_BB_2_mul11_out;
end
always @(*) begin
		ALU_BB_2_bit_select = ALU_BB_2_mul11[14:0];
end
always @(*) begin
	ALU_BB_2_mul12 = legup_mult_ALU_BB_2_mul12_out;
end
always @(*) begin
		ALU_BB_2_bit_select13 = ALU_BB_2_mul12[14:0];
end
always @(*) begin
		ALU_BB_2_bit_concat14 = {ALU_BB_2_bit_select13[14:0], ALU_BB_2_bit_concat14_bit_select_operand_2[16:0]};
end
always @(*) begin
		ALU_BB_2_add15 = (ALU_BB_2_bit_concat14 + ALU_BB_2_mul);
end
always @(*) begin
		ALU_BB_2_bit_concat16 = {ALU_BB_2_bit_select[14:0], ALU_BB_2_bit_concat16_bit_select_operand_2[16:0]};
end
always @(*) begin
		ALU_BB_2_add17 = (ALU_BB_2_bit_concat16 + ALU_BB_2_add15);
end
always @(*) begin
		ALU_BB_2_addr18 = (0 + (8 * {25'd0,for_loop_alu_cpp_24_5_inductionVar_stage0}));
end
always @(*) begin
		ALU_BB_2_bit_concat = {ALU_BB_2_add17[31:0], ALU_BB_2_add_reg_stage2[31:0]};
end
always @(posedge clk) begin
	if (reset)
		for_loop_alu_cpp_24_5_valid_bit_0 <= 1'd0;
	else	if (~(for_loop_alu_cpp_24_5_state_stall_0)) begin
		for_loop_alu_cpp_24_5_valid_bit_0 <= (for_loop_alu_cpp_24_5_II_counter & for_loop_alu_cpp_24_5_start);
	end
end
assign for_loop_alu_cpp_24_5_state_stall_0 = 1'd0;
always @(*) begin
	for_loop_alu_cpp_24_5_state_enable_0 = (for_loop_alu_cpp_24_5_valid_bit_0 & ~(for_loop_alu_cpp_24_5_state_stall_0));
end
always @(posedge clk) begin
	if (reset)
		for_loop_alu_cpp_24_5_valid_bit_1 <= 1'd0;
	else	if (~(for_loop_alu_cpp_24_5_state_stall_1)) begin
		for_loop_alu_cpp_24_5_valid_bit_1 <= for_loop_alu_cpp_24_5_state_enable_0;
	end
end
assign for_loop_alu_cpp_24_5_state_stall_1 = 1'd0;
always @(*) begin
	for_loop_alu_cpp_24_5_state_enable_1 = (for_loop_alu_cpp_24_5_valid_bit_1 & ~(for_loop_alu_cpp_24_5_state_stall_1));
end
always @(posedge clk) begin
	if (reset)
		for_loop_alu_cpp_24_5_valid_bit_2 <= 1'd0;
	else	if (~(for_loop_alu_cpp_24_5_state_stall_2)) begin
		for_loop_alu_cpp_24_5_valid_bit_2 <= for_loop_alu_cpp_24_5_state_enable_1;
	end
end
assign for_loop_alu_cpp_24_5_state_stall_2 = 1'd0;
always @(*) begin
	for_loop_alu_cpp_24_5_state_enable_2 = (for_loop_alu_cpp_24_5_valid_bit_2 & ~(for_loop_alu_cpp_24_5_state_stall_2));
end
always @(posedge clk) begin
	if (reset)
		for_loop_alu_cpp_24_5_valid_bit_3 <= 1'd0;
	else	if (~(for_loop_alu_cpp_24_5_state_stall_3)) begin
		for_loop_alu_cpp_24_5_valid_bit_3 <= for_loop_alu_cpp_24_5_state_enable_2;
	end
end
assign for_loop_alu_cpp_24_5_state_stall_3 = 1'd0;
always @(*) begin
	for_loop_alu_cpp_24_5_state_enable_3 = (for_loop_alu_cpp_24_5_valid_bit_3 & ~(for_loop_alu_cpp_24_5_state_stall_3));
end
always @(posedge clk) begin
	for_loop_alu_cpp_24_5_II_counter <= 1'd1;
end
always @(*) begin
	for_loop_alu_cpp_24_5_start = (for_loop_alu_cpp_24_5_activate_pipeline | ((for_loop_alu_cpp_24_5_active & ~(for_loop_alu_cpp_24_5_epilogue)) & ~(for_loop_alu_cpp_24_5_pipeline_exit_cond)));
	if (reset) begin
		for_loop_alu_cpp_24_5_start = 1'd0;
	end
end
always @(*) begin
	for_loop_alu_cpp_24_5_activate_pipeline = ((((fsm_stall == 1'd0) & for_loop_alu_cpp_24_5_begin_pipeline) & ~(for_loop_alu_cpp_24_5_active)) & ~(reset));
end
always @(posedge clk) begin
	if (for_loop_alu_cpp_24_5_state_enable_1) begin
		ALU_BB_2_add_reg_stage2 <= ALU_BB_2_add;
	end
end
always @(posedge clk) begin
	if (for_loop_alu_cpp_24_5_state_enable_0) begin
		ALU_BB_2_addr18_reg_stage1 <= ALU_BB_2_addr18;
	end
end
always @(posedge clk) begin
	if (for_loop_alu_cpp_24_5_state_enable_1) begin
		ALU_BB_2_addr18_reg_stage2 <= ALU_BB_2_addr18_reg_stage1;
	end
end
always @(posedge clk) begin
	if (reset)
		for_loop_alu_cpp_24_5_inductionVar_stage0 <= 7'd0;
	else begin
	if (for_loop_alu_cpp_24_5_activate_pipeline) begin
		for_loop_alu_cpp_24_5_inductionVar_stage0 <= 7'd0;
	end
	if ((for_loop_alu_cpp_24_5_II_counter & for_loop_alu_cpp_24_5_state_enable_0)) begin
		for_loop_alu_cpp_24_5_inductionVar_stage0 <= (for_loop_alu_cpp_24_5_inductionVar_stage0 + 7'd1);
	end
	end
end
always @(*) begin
	for_loop_alu_cpp_24_5_pipeline_exit_cond = (for_loop_alu_cpp_24_5_state_enable_0 & ({25'd0,for_loop_alu_cpp_24_5_inductionVar_stage0} == 99));
end
always @(posedge clk) begin
	if (reset)
		for_loop_alu_cpp_24_5_active <= 1'd0;
	else begin
	if (for_loop_alu_cpp_24_5_activate_pipeline) begin
		for_loop_alu_cpp_24_5_active <= 1'd1;
	end
	if (for_loop_alu_cpp_24_5_pipeline_finishing) begin
		for_loop_alu_cpp_24_5_active <= 1'd0;
	end
	end
end
always @(*) begin
	for_loop_alu_cpp_24_5_begin_pipeline = 1'd0;
	if (reset) begin
		for_loop_alu_cpp_24_5_begin_pipeline = 1'd0;
	end
	if ((((cur_state == LEGUP_0) & (fsm_stall == 1'd0)) & (start == 1'd1))) begin
		for_loop_alu_cpp_24_5_begin_pipeline = 1'd1;
	end
end
always @(posedge clk) begin
	if (reset)
		for_loop_alu_cpp_24_5_epilogue <= 1'd0;
	else begin
	if ((for_loop_alu_cpp_24_5_pipeline_exit_cond & for_loop_alu_cpp_24_5_active)) begin
		for_loop_alu_cpp_24_5_epilogue <= 1'd1;
	end
	if (for_loop_alu_cpp_24_5_pipeline_finishing) begin
		for_loop_alu_cpp_24_5_epilogue <= 1'd0;
	end
	end
end
always @(*) begin
	for_loop_alu_cpp_24_5_pipeline_finish = (for_loop_alu_cpp_24_5_pipeline_finishing | for_loop_alu_cpp_24_5_pipeline_finish_reg);
end
always @(*) begin
	for_loop_alu_cpp_24_5_pipeline_finishing = ((for_loop_alu_cpp_24_5_epilogue | for_loop_alu_cpp_24_5_pipeline_exit_cond) & for_loop_alu_cpp_24_5_only_last_stage_enabled);
end
always @(*) begin
	for_loop_alu_cpp_24_5_only_last_stage_enabled = ((for_loop_alu_cpp_24_5_num_active_iterations == 1'd1) & for_loop_alu_cpp_24_5_state_enable_3);
end
always @(posedge clk) begin
	if (reset)
		for_loop_alu_cpp_24_5_num_active_iterations <= 1'd0;
	else begin
	if ((for_loop_alu_cpp_24_5_inserting_new_iteration & ~(for_loop_alu_cpp_24_5_state_enable_3))) begin
		for_loop_alu_cpp_24_5_num_active_iterations <= (for_loop_alu_cpp_24_5_num_active_iterations + 1'd1);
	end
	if ((~(for_loop_alu_cpp_24_5_inserting_new_iteration) & for_loop_alu_cpp_24_5_state_enable_3)) begin
		for_loop_alu_cpp_24_5_num_active_iterations <= (for_loop_alu_cpp_24_5_num_active_iterations - 1'd1);
	end
	end
end
always @(*) begin
	for_loop_alu_cpp_24_5_inserting_new_iteration = ((~(for_loop_alu_cpp_24_5_state_stall_0) & for_loop_alu_cpp_24_5_II_counter) & for_loop_alu_cpp_24_5_start);
end
always @(posedge clk) begin
	for_loop_alu_cpp_24_5_pipeline_finish_reg <= for_loop_alu_cpp_24_5_pipeline_finish;
	if (reset)
		for_loop_alu_cpp_24_5_pipeline_finish_reg <= 1'd0;
	else	if (for_loop_alu_cpp_24_5_activate_pipeline) begin
		for_loop_alu_cpp_24_5_pipeline_finish_reg <= 1'd0;
	end
end
always @(*) begin
	a_read_data_wire_a = a_read_data_a;
end
always @(*) begin
	a_clken_pipeline_cond = ((cur_state == LEGUP_pipeline_wait_for_loop_alu_cpp_24_5_2) & ~(for_loop_alu_cpp_24_5_state_stall_1));
end
always @(*) begin
	b_read_data_wire_a = b_read_data_a;
end
always @(*) begin
	b_clken_pipeline_cond = ((cur_state == LEGUP_pipeline_wait_for_loop_alu_cpp_24_5_2) & ~(for_loop_alu_cpp_24_5_state_stall_1));
end
assign ALU_BB_2_bit_concat7_bit_select_operand_0 = 17'd0;
assign ALU_BB_2_bit_concat8_bit_select_operand_0 = 17'd0;
assign ALU_BB_2_bit_concat9_bit_select_operand_0 = 15'd0;
assign ALU_BB_2_bit_concat10_bit_select_operand_0 = 15'd0;
always @(*) begin
	legup_mult_unsigned_17_17_1_0_clock = clk;
end
always @(*) begin
	legup_mult_unsigned_17_17_1_0_aclr = reset;
end
always @(*) begin
	legup_mult_unsigned_17_17_1_0_clken = legup_mult_ALU_BB_2_mul_en;
end
always @(*) begin
	legup_mult_unsigned_17_17_1_0_dataa = ALU_BB_2_bit_concat9;
end
always @(*) begin
	legup_mult_unsigned_17_17_1_0_datab = ALU_BB_2_bit_concat10;
end
always @(*) begin
	legup_mult_ALU_BB_2_mul_out_actual = legup_mult_unsigned_17_17_1_0_result;
end
always @(*) begin
	legup_mult_ALU_BB_2_mul_out = legup_mult_ALU_BB_2_mul_out_actual[31:0];
end
always @(*) begin
	legup_mult_ALU_BB_2_mul_en = legup_mult_ALU_BB_2_mul_en_pipeline_cond;
end
always @(*) begin
	legup_mult_ALU_BB_2_mul_en_pipeline_cond = ((cur_state == LEGUP_pipeline_wait_for_loop_alu_cpp_24_5_2) & ~(for_loop_alu_cpp_24_5_state_stall_2));
end
always @(*) begin
	legup_mult_unsigned_17_15_1_1_clock = clk;
end
always @(*) begin
	legup_mult_unsigned_17_15_1_1_aclr = reset;
end
always @(*) begin
	legup_mult_unsigned_17_15_1_1_clken = legup_mult_ALU_BB_2_mul11_en;
end
always @(*) begin
	legup_mult_unsigned_17_15_1_1_dataa = ALU_BB_2_bit_concat9;
end
always @(*) begin
	legup_mult_unsigned_17_15_1_1_datab = ALU_BB_2_bit_concat8;
end
always @(*) begin
	legup_mult_ALU_BB_2_mul11_out_actual = legup_mult_unsigned_17_15_1_1_result;
end
always @(*) begin
	legup_mult_ALU_BB_2_mul11_out = $signed(legup_mult_ALU_BB_2_mul11_out_actual);
end
always @(*) begin
	legup_mult_ALU_BB_2_mul11_en = legup_mult_ALU_BB_2_mul11_en_pipeline_cond;
end
always @(*) begin
	legup_mult_ALU_BB_2_mul11_en_pipeline_cond = ((cur_state == LEGUP_pipeline_wait_for_loop_alu_cpp_24_5_2) & ~(for_loop_alu_cpp_24_5_state_stall_2));
end
always @(*) begin
	legup_mult_unsigned_15_17_1_2_clock = clk;
end
always @(*) begin
	legup_mult_unsigned_15_17_1_2_aclr = reset;
end
always @(*) begin
	legup_mult_unsigned_15_17_1_2_clken = legup_mult_ALU_BB_2_mul12_en;
end
always @(*) begin
	legup_mult_unsigned_15_17_1_2_dataa = ALU_BB_2_bit_concat7;
end
always @(*) begin
	legup_mult_unsigned_15_17_1_2_datab = ALU_BB_2_bit_concat10;
end
always @(*) begin
	legup_mult_ALU_BB_2_mul12_out_actual = legup_mult_unsigned_15_17_1_2_result;
end
always @(*) begin
	legup_mult_ALU_BB_2_mul12_out = $signed(legup_mult_ALU_BB_2_mul12_out_actual);
end
always @(*) begin
	legup_mult_ALU_BB_2_mul12_en = legup_mult_ALU_BB_2_mul12_en_pipeline_cond;
end
always @(*) begin
	legup_mult_ALU_BB_2_mul12_en_pipeline_cond = ((cur_state == LEGUP_pipeline_wait_for_loop_alu_cpp_24_5_2) & ~(for_loop_alu_cpp_24_5_state_stall_2));
end
assign ALU_BB_2_bit_concat14_bit_select_operand_2 = 17'd0;
assign ALU_BB_2_bit_concat16_bit_select_operand_2 = 17'd0;
always @(*) begin
	result_clken_pipeline_cond = ((cur_state == LEGUP_pipeline_wait_for_loop_alu_cpp_24_5_2) & ~(for_loop_alu_cpp_24_5_state_stall_2));
end
always @(*) begin
	ready = (cur_state == LEGUP_0);
end
always @(posedge clk) begin
	if ((cur_state == LEGUP_0)) begin
		finish <= 1'd0;
	end
	if ((cur_state == LEGUP_F_ALU_BB_1_1)) begin
		finish <= (fsm_stall == 1'd0);
	end
end
always @(*) begin
	a_clken = a_clken_pipeline_cond;
end
always @(*) begin
	a_read_en_a = 1'd0;
	if (for_loop_alu_cpp_24_5_state_enable_0) begin
		a_read_en_a = 1'd1;
	end
end
always @(*) begin
	a_address_a = 7'd0;
	if (for_loop_alu_cpp_24_5_valid_bit_0) begin
		a_address_a = (ALU_BB_2_addr >> 2'd2);
	end
end
assign a_read_en_b = 1'd0;
assign a_address_b = 7'd0;
always @(*) begin
	b_clken = b_clken_pipeline_cond;
end
always @(*) begin
	b_read_en_a = 1'd0;
	if (for_loop_alu_cpp_24_5_state_enable_0) begin
		b_read_en_a = 1'd1;
	end
end
always @(*) begin
	b_address_a = 7'd0;
	if (for_loop_alu_cpp_24_5_valid_bit_0) begin
		b_address_a = (ALU_BB_2_addr3 >> 2'd2);
	end
end
assign b_read_en_b = 1'd0;
assign b_address_b = 7'd0;
always @(*) begin
	result_clken = result_clken_pipeline_cond;
end
always @(*) begin
	result_write_en_a = 1'd0;
	if (for_loop_alu_cpp_24_5_state_enable_2) begin
		result_write_en_a = 1'd1;
	end
end
always @(*) begin
	result_write_data_a = 64'd0;
	if (for_loop_alu_cpp_24_5_valid_bit_2) begin
		result_write_data_a = ALU_BB_2_bit_concat;
	end
end
assign result_read_en_a = 1'd0;
always @(*) begin
	result_address_a = 7'd0;
	if (for_loop_alu_cpp_24_5_valid_bit_2) begin
		result_address_a = (ALU_BB_2_addr18_reg_stage2 >> 2'd3);
	end
end
assign result_write_en_b = 1'd0;
assign result_write_data_b = 64'd0;
assign result_read_en_b = 1'd0;
assign result_address_b = 7'd0;

endmodule



// ©2022 Microchip Technology Inc. and its subsidiaries
//
// Subject to your compliance with these terms, you may use this Microchip
// software and any derivatives exclusively with Microchip products. You are
// responsible for complying with third party license terms applicable to your
// use of third party software (including open source software) that may
// accompany this Microchip software. SOFTWARE IS “AS IS.” NO WARRANTIES,
// WHETHER EXPRESS, IMPLIED OR STATUTORY, APPLY TO THIS SOFTWARE, INCLUDING
// ANY IMPLIED WARRANTIES OF NON-INFRINGEMENT, MERCHANTABILITY, OR FITNESS FOR
// A PARTICULAR PURPOSE. IN NO EVENT WILL MICROCHIP BE LIABLE FOR ANY
// INDIRECT, SPECIAL, PUNITIVE, INCIDENTAL OR CONSEQUENTIAL LOSS, DAMAGE, COST
// OR EXPENSE OF ANY KIND WHATSOEVER RELATED TO THE SOFTWARE, HOWEVER CAUSED,
// EVEN IF MICROCHIP HAS BEEN ADVISED OF THE POSSIBILITY OR THE DAMAGES ARE
// FORESEEABLE.  TO THE FULLEST EXTENT ALLOWED BY LAW, MICROCHIP’S TOTAL
// LIABILITY ON ALL CLAIMS LATED TO THE SOFTWARE WILL NOT EXCEED AMOUNT OF
// FEES, IF ANY, YOU PAID DIRECTLY TO MICROCHIP FOR THIS SOFTWARE. MICROCHIP
// OFFERS NO SUPPORT FOR THE SOFTWARE. YOU MAY CONTACT MICROCHIP AT
// https://www.microchip.com/en-us/support-and-training/design-help/client-support-services
// TO INQUIRE ABOUT SUPPORT SERVICES AND APPLICABLE FEES, IF AVAILABLE.

`timescale 1ns / 1ns
module ALU_legup_mult # (
  parameter widtha = 32,
  parameter widthb = 32,
  parameter widthp = 64,
  parameter pipeline = 3,
  parameter representation = "UNSIGNED",
  parameter pipeline_stallable = 0 
) (
  input clock,
  input aclr,
  input clken,
  input [widtha-1:0] dataa,
  input [widthb-1:0] datab,
  output [widthp-1:0] result
);

generate 
if (pipeline == 0) begin
  // If the number of pipeline stages is 0, 
  // instantiate the combinational multiplier
  ALU_legup_mult_core legup_mult_core_inst(
      .dataa(dataa),
      .datab(datab),
      .result(result) 
  );
  defparam legup_mult_core_inst.widtha = widtha;
  defparam legup_mult_core_inst.widthb = widthb;
  defparam legup_mult_core_inst.widthp = widthp;
  defparam legup_mult_core_inst.representation = representation;

end else if (pipeline_stallable == 0) begin
  // If the datapath that uses the multiplier is not a pipeline or 
  // is a pipeline but is not stallable, or if the number of pipeline stages
  // is 1 or less,
  // simply instantiate the normal multiplier
  ALU_legup_mult_pipelined legup_mult_pipelined_inst(
      .clock(clock),
      .aclr(aclr),
      .clken(clken),
      .dataa(dataa),
      .datab(datab),
      .result(result) 
  );
  defparam legup_mult_pipelined_inst.widtha = widtha;
  defparam legup_mult_pipelined_inst.widthb = widthb;
  defparam legup_mult_pipelined_inst.widthp = widthp;
  defparam legup_mult_pipelined_inst.pipeline = pipeline;
  defparam legup_mult_pipelined_inst.representation = representation;

end 
endgenerate

endmodule


// ©2022 Microchip Technology Inc. and its subsidiaries
//
// Subject to your compliance with these terms, you may use this Microchip
// software and any derivatives exclusively with Microchip products. You are
// responsible for complying with third party license terms applicable to your
// use of third party software (including open source software) that may
// accompany this Microchip software. SOFTWARE IS “AS IS.” NO WARRANTIES,
// WHETHER EXPRESS, IMPLIED OR STATUTORY, APPLY TO THIS SOFTWARE, INCLUDING
// ANY IMPLIED WARRANTIES OF NON-INFRINGEMENT, MERCHANTABILITY, OR FITNESS FOR
// A PARTICULAR PURPOSE. IN NO EVENT WILL MICROCHIP BE LIABLE FOR ANY
// INDIRECT, SPECIAL, PUNITIVE, INCIDENTAL OR CONSEQUENTIAL LOSS, DAMAGE, COST
// OR EXPENSE OF ANY KIND WHATSOEVER RELATED TO THE SOFTWARE, HOWEVER CAUSED,
// EVEN IF MICROCHIP HAS BEEN ADVISED OF THE POSSIBILITY OR THE DAMAGES ARE
// FORESEEABLE.  TO THE FULLEST EXTENT ALLOWED BY LAW, MICROCHIP’S TOTAL
// LIABILITY ON ALL CLAIMS LATED TO THE SOFTWARE WILL NOT EXCEED AMOUNT OF
// FEES, IF ANY, YOU PAID DIRECTLY TO MICROCHIP FOR THIS SOFTWARE. MICROCHIP
// OFFERS NO SUPPORT FOR THE SOFTWARE. YOU MAY CONTACT MICROCHIP AT
// https://www.microchip.com/en-us/support-and-training/design-help/client-support-services
// TO INQUIRE ABOUT SUPPORT SERVICES AND APPLICABLE FEES, IF AVAILABLE.

// combinational generic multiplier
`timescale 1ns / 1ns

module ALU_legup_mult_core(
    dataa,
    datab,
    result  
);

parameter widtha = 32;
parameter widthb = 32;
parameter widthp = 64;
parameter representation = "UNSIGNED";

input [widtha-1:0] dataa;
input [widthb-1:0] datab;
output [widthp-1:0] result;

generate
if (representation == "UNSIGNED")
begin

    wire [widtha-1:0] dataa_in = dataa;
    wire [widthb-1:0] datab_in = datab;
    assign result = dataa_in * datab_in;

end else begin

    wire signed [widtha-1:0] dataa_in = dataa;
    wire signed [widthb-1:0] datab_in = datab;
    assign result = dataa_in * datab_in;

end
endgenerate

endmodule

// ©2022 Microchip Technology Inc. and its subsidiaries
//
// Subject to your compliance with these terms, you may use this Microchip
// software and any derivatives exclusively with Microchip products. You are
// responsible for complying with third party license terms applicable to your
// use of third party software (including open source software) that may
// accompany this Microchip software. SOFTWARE IS “AS IS.” NO WARRANTIES,
// WHETHER EXPRESS, IMPLIED OR STATUTORY, APPLY TO THIS SOFTWARE, INCLUDING
// ANY IMPLIED WARRANTIES OF NON-INFRINGEMENT, MERCHANTABILITY, OR FITNESS FOR
// A PARTICULAR PURPOSE. IN NO EVENT WILL MICROCHIP BE LIABLE FOR ANY
// INDIRECT, SPECIAL, PUNITIVE, INCIDENTAL OR CONSEQUENTIAL LOSS, DAMAGE, COST
// OR EXPENSE OF ANY KIND WHATSOEVER RELATED TO THE SOFTWARE, HOWEVER CAUSED,
// EVEN IF MICROCHIP HAS BEEN ADVISED OF THE POSSIBILITY OR THE DAMAGES ARE
// FORESEEABLE.  TO THE FULLEST EXTENT ALLOWED BY LAW, MICROCHIP’S TOTAL
// LIABILITY ON ALL CLAIMS LATED TO THE SOFTWARE WILL NOT EXCEED AMOUNT OF
// FEES, IF ANY, YOU PAID DIRECTLY TO MICROCHIP FOR THIS SOFTWARE. MICROCHIP
// OFFERS NO SUPPORT FOR THE SOFTWARE. YOU MAY CONTACT MICROCHIP AT
// https://www.microchip.com/en-us/support-and-training/design-help/client-support-services
// TO INQUIRE ABOUT SUPPORT SERVICES AND APPLICABLE FEES, IF AVAILABLE.

// generic multiplier with parameterizable pipeline stages
`timescale 1ns / 1ns
module ALU_legup_mult_pipelined(
    clock,
    aclr,
    clken, 
    dataa,
    datab,
    result  
);

parameter widtha = 32;
parameter widthb = 32;
parameter widthp = 64;
parameter pipeline = 3;
parameter representation = "UNSIGNED";
localparam num_input_pipelines = pipeline >> 1;
localparam num_output_pipelines = pipeline - num_input_pipelines;

input clock;
input aclr;
input clken; 

input [widtha-1:0] dataa;
input [widthb-1:0] datab;
output [widthp-1:0] result;

`define PIPELINED_MULTIPLIER_CORE                                                                                \
    integer input_stage;                                                                                         \
    always @(*)                                                                                                  \
    begin                                                                                                        \
      dataa_reg[0] <= dataa;                                                                                     \
      datab_reg[0] <= datab;                                                                                     \
    end                                                                                                          \
    always @(posedge clock)                                                                                      \
    begin                                                                                                        \
      for (input_stage=0; input_stage<num_input_pipelines; input_stage=input_stage+1) begin                      \
        if (aclr) begin                                                                                          \
          dataa_reg[input_stage+1] <= 'd0;                                                                       \
          datab_reg[input_stage+1] <= 'd0;                                                                       \
        end else if (clken) begin                                                                                \
          dataa_reg[input_stage+1] <= dataa_reg[input_stage];                                                    \
          datab_reg[input_stage+1] <= datab_reg[input_stage];                                                    \
        end                                                                                                      \
      end                                                                                                        \
    end                                                                                                          \
    integer output_stage;                                                                                        \
    always @(*)                                                                                                  \
    begin                                                                                                        \
      result_reg[0] <= dataa_reg[num_input_pipelines] * datab_reg[num_input_pipelines];                          \
    end                                                                                                          \
    always @(posedge clock)                                                                                      \
    begin                                                                                                        \
      for (output_stage=0; output_stage<num_output_pipelines; output_stage=output_stage+1) begin                 \
        if (aclr) begin                                                                                          \
           result_reg[output_stage+1] <= 'd0;                                                                    \
        end else if (clken) begin                                                                                \
           result_reg[output_stage+1] <= result_reg[output_stage];                                               \
        end                                                                                                      \
      end                                                                                                        \
    end                                                                                                          \
    assign result = result_reg[num_output_pipelines];

generate
if (representation == "UNSIGNED")
begin
    reg [widtha-1:0] dataa_reg [num_input_pipelines:0];
    reg [widthb-1:0] datab_reg [num_input_pipelines:0];
    reg [widthp-1:0] result_reg [num_output_pipelines:0];

    `PIPELINED_MULTIPLIER_CORE

end else begin

    reg signed [widtha-1:0] dataa_reg [num_input_pipelines:0];
    reg signed [widthb-1:0] datab_reg [num_input_pipelines:0];
    reg signed [widthp-1:0] result_reg [num_output_pipelines:0];

    `PIPELINED_MULTIPLIER_CORE

end
endgenerate

endmodule

