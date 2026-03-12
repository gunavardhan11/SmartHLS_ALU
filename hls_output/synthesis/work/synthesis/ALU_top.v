`timescale 1 ns/100 ps
// Version: 2025.1 2025.1.0.14


module ALU_legup_mult_pipelined_17s_15s_32s_1s_UNSIGNED_0s_1s(
       a_read_data_a,
       b_read_data_a,
       legup_mult_unsigned_17_15_1_1_result,
       clk,
       N_232_i,
       reset_i
    );
input  [31:17] a_read_data_a;
input  [16:0] b_read_data_a;
output [14:0] legup_mult_unsigned_17_15_1_1_result;
input  clk;
input  N_232_i;
input  reset_i;

    wire [47:0] result_reg_1__NC;
    wire [31:15] result_reg_1_;
    wire [47:32] result_reg_1__ONC;
    wire OVFL_CARRYOUT_0, GND, VCC;
    
    MACC_PA \genblk1.result_reg[0]_mulonly_0[31:0]  (.A({GND, 
        b_read_data_a[16], b_read_data_a[15], b_read_data_a[14], 
        b_read_data_a[13], b_read_data_a[12], b_read_data_a[11], 
        b_read_data_a[10], b_read_data_a[9], b_read_data_a[8], 
        b_read_data_a[7], b_read_data_a[6], b_read_data_a[5], 
        b_read_data_a[4], b_read_data_a[3], b_read_data_a[2], 
        b_read_data_a[1], b_read_data_a[0]}), .AL_N(VCC), .ARSHFT17(
        GND), .ARSHFT17_AD_N(VCC), .ARSHFT17_BYPASS(VCC), .ARSHFT17_EN(
        VCC), .ARSHFT17_SD_N(GND), .ARSHFT17_SL_N(VCC), .A_BYPASS(VCC), 
        .A_EN(VCC), .A_SRST_N(VCC), .B({GND, GND, GND, 
        a_read_data_a[31], a_read_data_a[30], a_read_data_a[29], 
        a_read_data_a[28], a_read_data_a[27], a_read_data_a[26], 
        a_read_data_a[25], a_read_data_a[24], a_read_data_a[23], 
        a_read_data_a[22], a_read_data_a[21], a_read_data_a[20], 
        a_read_data_a[19], a_read_data_a[18], a_read_data_a[17]}), 
        .B_BYPASS(VCC), .B_EN(VCC), .B_SRST_N(VCC), .C({GND, GND, GND, 
        GND, GND, GND, GND, GND, GND, GND, GND, GND, GND, GND, GND, 
        GND, GND, GND, GND, GND, GND, GND, GND, GND, GND, GND, GND, 
        GND, GND, GND, GND, GND, GND, GND, GND, GND, GND, GND, GND, 
        GND, GND, GND, GND, GND, GND, GND, GND, GND}), .CARRYIN(GND), 
        .CDIN({GND, GND, GND, GND, GND, GND, GND, GND, GND, GND, GND, 
        GND, GND, GND, GND, GND, GND, GND, GND, GND, GND, GND, GND, 
        GND, GND, GND, GND, GND, GND, GND, GND, GND, GND, GND, GND, 
        GND, GND, GND, GND, GND, GND, GND, GND, GND, GND, GND, GND, 
        GND}), .CDIN_FDBK_SEL({GND, GND}), .CDIN_FDBK_SEL_AD_N({VCC, 
        VCC}), .CDIN_FDBK_SEL_BYPASS(VCC), .CDIN_FDBK_SEL_EN(VCC), 
        .CDIN_FDBK_SEL_SD_N({GND, GND}), .CDIN_FDBK_SEL_SL_N(VCC), 
        .CLK(clk), .C_ARST_N(VCC), .C_BYPASS(VCC), .C_EN(VCC), 
        .C_SRST_N(VCC), .D({GND, GND, GND, GND, GND, GND, GND, GND, 
        GND, GND, GND, GND, GND, GND, GND, GND, GND, GND}), .DOTP(GND), 
        .D_ARST_N(VCC), .D_BYPASS(VCC), .D_EN(VCC), .D_SRST_N(VCC), 
        .OVFL_CARRYOUT_SEL(GND), .PASUB(GND), .PASUB_AD_N(VCC), 
        .PASUB_BYPASS(VCC), .PASUB_EN(VCC), .PASUB_SD_N(GND), 
        .PASUB_SL_N(VCC), .P_BYPASS(GND), .P_EN(N_232_i), .P_SRST_N(
        reset_i), .SIMD(GND), .SUB(GND), .SUB_AD_N(VCC), .SUB_BYPASS(
        VCC), .SUB_EN(VCC), .SUB_SD_N(VCC), .SUB_SL_N(VCC), .CDOUT({
        result_reg_1__NC[47], result_reg_1__NC[46], 
        result_reg_1__NC[45], result_reg_1__NC[44], 
        result_reg_1__NC[43], result_reg_1__NC[42], 
        result_reg_1__NC[41], result_reg_1__NC[40], 
        result_reg_1__NC[39], result_reg_1__NC[38], 
        result_reg_1__NC[37], result_reg_1__NC[36], 
        result_reg_1__NC[35], result_reg_1__NC[34], 
        result_reg_1__NC[33], result_reg_1__NC[32], 
        result_reg_1__NC[31], result_reg_1__NC[30], 
        result_reg_1__NC[29], result_reg_1__NC[28], 
        result_reg_1__NC[27], result_reg_1__NC[26], 
        result_reg_1__NC[25], result_reg_1__NC[24], 
        result_reg_1__NC[23], result_reg_1__NC[22], 
        result_reg_1__NC[21], result_reg_1__NC[20], 
        result_reg_1__NC[19], result_reg_1__NC[18], 
        result_reg_1__NC[17], result_reg_1__NC[16], 
        result_reg_1__NC[15], result_reg_1__NC[14], 
        result_reg_1__NC[13], result_reg_1__NC[12], 
        result_reg_1__NC[11], result_reg_1__NC[10], 
        result_reg_1__NC[9], result_reg_1__NC[8], result_reg_1__NC[7], 
        result_reg_1__NC[6], result_reg_1__NC[5], result_reg_1__NC[4], 
        result_reg_1__NC[3], result_reg_1__NC[2], result_reg_1__NC[1], 
        result_reg_1__NC[0]}), .OVFL_CARRYOUT(OVFL_CARRYOUT_0), .P({
        result_reg_1__ONC[47], result_reg_1__ONC[46], 
        result_reg_1__ONC[45], result_reg_1__ONC[44], 
        result_reg_1__ONC[43], result_reg_1__ONC[42], 
        result_reg_1__ONC[41], result_reg_1__ONC[40], 
        result_reg_1__ONC[39], result_reg_1__ONC[38], 
        result_reg_1__ONC[37], result_reg_1__ONC[36], 
        result_reg_1__ONC[35], result_reg_1__ONC[34], 
        result_reg_1__ONC[33], result_reg_1__ONC[32], 
        result_reg_1_[31], result_reg_1_[30], result_reg_1_[29], 
        result_reg_1_[28], result_reg_1_[27], result_reg_1_[26], 
        result_reg_1_[25], result_reg_1_[24], result_reg_1_[23], 
        result_reg_1_[22], result_reg_1_[21], result_reg_1_[20], 
        result_reg_1_[19], result_reg_1_[18], result_reg_1_[17], 
        result_reg_1_[16], result_reg_1_[15], 
        legup_mult_unsigned_17_15_1_1_result[14], 
        legup_mult_unsigned_17_15_1_1_result[13], 
        legup_mult_unsigned_17_15_1_1_result[12], 
        legup_mult_unsigned_17_15_1_1_result[11], 
        legup_mult_unsigned_17_15_1_1_result[10], 
        legup_mult_unsigned_17_15_1_1_result[9], 
        legup_mult_unsigned_17_15_1_1_result[8], 
        legup_mult_unsigned_17_15_1_1_result[7], 
        legup_mult_unsigned_17_15_1_1_result[6], 
        legup_mult_unsigned_17_15_1_1_result[5], 
        legup_mult_unsigned_17_15_1_1_result[4], 
        legup_mult_unsigned_17_15_1_1_result[3], 
        legup_mult_unsigned_17_15_1_1_result[2], 
        legup_mult_unsigned_17_15_1_1_result[1], 
        legup_mult_unsigned_17_15_1_1_result[0]}));
    VCC VCC_Z (.Y(VCC));
    GND GND_Z (.Y(GND));
    
endmodule


module ALU_legup_mult_17s_15s_32s_1s_UNSIGNED_0s(
       legup_mult_unsigned_17_15_1_1_result,
       b_read_data_a,
       a_read_data_a,
       reset_i,
       N_232_i,
       clk
    );
output [14:0] legup_mult_unsigned_17_15_1_1_result;
input  [16:0] b_read_data_a;
input  [31:17] a_read_data_a;
input  reset_i;
input  N_232_i;
input  clk;

    wire GND, VCC;
    
    ALU_legup_mult_pipelined_17s_15s_32s_1s_UNSIGNED_0s_1s 
        \genblk1.legup_mult_pipelined_inst  (.a_read_data_a({
        a_read_data_a[31], a_read_data_a[30], a_read_data_a[29], 
        a_read_data_a[28], a_read_data_a[27], a_read_data_a[26], 
        a_read_data_a[25], a_read_data_a[24], a_read_data_a[23], 
        a_read_data_a[22], a_read_data_a[21], a_read_data_a[20], 
        a_read_data_a[19], a_read_data_a[18], a_read_data_a[17]}), 
        .b_read_data_a({b_read_data_a[16], b_read_data_a[15], 
        b_read_data_a[14], b_read_data_a[13], b_read_data_a[12], 
        b_read_data_a[11], b_read_data_a[10], b_read_data_a[9], 
        b_read_data_a[8], b_read_data_a[7], b_read_data_a[6], 
        b_read_data_a[5], b_read_data_a[4], b_read_data_a[3], 
        b_read_data_a[2], b_read_data_a[1], b_read_data_a[0]}), 
        .legup_mult_unsigned_17_15_1_1_result({
        legup_mult_unsigned_17_15_1_1_result[14], 
        legup_mult_unsigned_17_15_1_1_result[13], 
        legup_mult_unsigned_17_15_1_1_result[12], 
        legup_mult_unsigned_17_15_1_1_result[11], 
        legup_mult_unsigned_17_15_1_1_result[10], 
        legup_mult_unsigned_17_15_1_1_result[9], 
        legup_mult_unsigned_17_15_1_1_result[8], 
        legup_mult_unsigned_17_15_1_1_result[7], 
        legup_mult_unsigned_17_15_1_1_result[6], 
        legup_mult_unsigned_17_15_1_1_result[5], 
        legup_mult_unsigned_17_15_1_1_result[4], 
        legup_mult_unsigned_17_15_1_1_result[3], 
        legup_mult_unsigned_17_15_1_1_result[2], 
        legup_mult_unsigned_17_15_1_1_result[1], 
        legup_mult_unsigned_17_15_1_1_result[0]}), .clk(clk), .N_232_i(
        N_232_i), .reset_i(reset_i));
    VCC VCC_Z (.Y(VCC));
    GND GND_Z (.Y(GND));
    
endmodule


module ALU_legup_mult_pipelined_15s_17s_32s_1s_UNSIGNED_0s_1s(
       a_read_data_a,
       b_read_data_a,
       legup_mult_unsigned_15_17_1_2_result,
       clk,
       reset_i,
       ALU_BB_2_add17_0_0,
       N_232_i_1z,
       reset,
       a_clken
    );
input  [16:0] a_read_data_a;
input  [31:17] b_read_data_a;
output [14:1] legup_mult_unsigned_15_17_1_2_result;
input  clk;
input  reset_i;
output ALU_BB_2_add17_0_0;
output N_232_i_1z;
input  reset;
input  a_clken;

    wire [47:0] result_reg_1__NC;
    wire [31:15] result_reg_1_;
    wire [47:32] result_reg_1__ONC;
    wire OVFL_CARRYOUT_1, GND, VCC;
    
    MACC_PA \genblk1.result_reg[0]_mulonly_0[31:0]  (.A({GND, GND, GND, 
        b_read_data_a[31], b_read_data_a[30], b_read_data_a[29], 
        b_read_data_a[28], b_read_data_a[27], b_read_data_a[26], 
        b_read_data_a[25], b_read_data_a[24], b_read_data_a[23], 
        b_read_data_a[22], b_read_data_a[21], b_read_data_a[20], 
        b_read_data_a[19], b_read_data_a[18], b_read_data_a[17]}), 
        .AL_N(VCC), .ARSHFT17(GND), .ARSHFT17_AD_N(VCC), 
        .ARSHFT17_BYPASS(VCC), .ARSHFT17_EN(VCC), .ARSHFT17_SD_N(GND), 
        .ARSHFT17_SL_N(VCC), .A_BYPASS(VCC), .A_EN(VCC), .A_SRST_N(VCC)
        , .B({GND, a_read_data_a[16], a_read_data_a[15], 
        a_read_data_a[14], a_read_data_a[13], a_read_data_a[12], 
        a_read_data_a[11], a_read_data_a[10], a_read_data_a[9], 
        a_read_data_a[8], a_read_data_a[7], a_read_data_a[6], 
        a_read_data_a[5], a_read_data_a[4], a_read_data_a[3], 
        a_read_data_a[2], a_read_data_a[1], a_read_data_a[0]}), 
        .B_BYPASS(VCC), .B_EN(VCC), .B_SRST_N(VCC), .C({GND, GND, GND, 
        GND, GND, GND, GND, GND, GND, GND, GND, GND, GND, GND, GND, 
        GND, GND, GND, GND, GND, GND, GND, GND, GND, GND, GND, GND, 
        GND, GND, GND, GND, GND, GND, GND, GND, GND, GND, GND, GND, 
        GND, GND, GND, GND, GND, GND, GND, GND, GND}), .CARRYIN(GND), 
        .CDIN({GND, GND, GND, GND, GND, GND, GND, GND, GND, GND, GND, 
        GND, GND, GND, GND, GND, GND, GND, GND, GND, GND, GND, GND, 
        GND, GND, GND, GND, GND, GND, GND, GND, GND, GND, GND, GND, 
        GND, GND, GND, GND, GND, GND, GND, GND, GND, GND, GND, GND, 
        GND}), .CDIN_FDBK_SEL({GND, GND}), .CDIN_FDBK_SEL_AD_N({VCC, 
        VCC}), .CDIN_FDBK_SEL_BYPASS(VCC), .CDIN_FDBK_SEL_EN(VCC), 
        .CDIN_FDBK_SEL_SD_N({GND, GND}), .CDIN_FDBK_SEL_SL_N(VCC), 
        .CLK(clk), .C_ARST_N(VCC), .C_BYPASS(VCC), .C_EN(VCC), 
        .C_SRST_N(VCC), .D({GND, GND, GND, GND, GND, GND, GND, GND, 
        GND, GND, GND, GND, GND, GND, GND, GND, GND, GND}), .DOTP(GND), 
        .D_ARST_N(VCC), .D_BYPASS(VCC), .D_EN(VCC), .D_SRST_N(VCC), 
        .OVFL_CARRYOUT_SEL(GND), .PASUB(GND), .PASUB_AD_N(VCC), 
        .PASUB_BYPASS(VCC), .PASUB_EN(VCC), .PASUB_SD_N(GND), 
        .PASUB_SL_N(VCC), .P_BYPASS(GND), .P_EN(N_232_i_1z), .P_SRST_N(
        reset_i), .SIMD(GND), .SUB(GND), .SUB_AD_N(VCC), .SUB_BYPASS(
        VCC), .SUB_EN(VCC), .SUB_SD_N(VCC), .SUB_SL_N(VCC), .CDOUT({
        result_reg_1__NC[47], result_reg_1__NC[46], 
        result_reg_1__NC[45], result_reg_1__NC[44], 
        result_reg_1__NC[43], result_reg_1__NC[42], 
        result_reg_1__NC[41], result_reg_1__NC[40], 
        result_reg_1__NC[39], result_reg_1__NC[38], 
        result_reg_1__NC[37], result_reg_1__NC[36], 
        result_reg_1__NC[35], result_reg_1__NC[34], 
        result_reg_1__NC[33], result_reg_1__NC[32], 
        result_reg_1__NC[31], result_reg_1__NC[30], 
        result_reg_1__NC[29], result_reg_1__NC[28], 
        result_reg_1__NC[27], result_reg_1__NC[26], 
        result_reg_1__NC[25], result_reg_1__NC[24], 
        result_reg_1__NC[23], result_reg_1__NC[22], 
        result_reg_1__NC[21], result_reg_1__NC[20], 
        result_reg_1__NC[19], result_reg_1__NC[18], 
        result_reg_1__NC[17], result_reg_1__NC[16], 
        result_reg_1__NC[15], result_reg_1__NC[14], 
        result_reg_1__NC[13], result_reg_1__NC[12], 
        result_reg_1__NC[11], result_reg_1__NC[10], 
        result_reg_1__NC[9], result_reg_1__NC[8], result_reg_1__NC[7], 
        result_reg_1__NC[6], result_reg_1__NC[5], result_reg_1__NC[4], 
        result_reg_1__NC[3], result_reg_1__NC[2], result_reg_1__NC[1], 
        result_reg_1__NC[0]}), .OVFL_CARRYOUT(OVFL_CARRYOUT_1), .P({
        result_reg_1__ONC[47], result_reg_1__ONC[46], 
        result_reg_1__ONC[45], result_reg_1__ONC[44], 
        result_reg_1__ONC[43], result_reg_1__ONC[42], 
        result_reg_1__ONC[41], result_reg_1__ONC[40], 
        result_reg_1__ONC[39], result_reg_1__ONC[38], 
        result_reg_1__ONC[37], result_reg_1__ONC[36], 
        result_reg_1__ONC[35], result_reg_1__ONC[34], 
        result_reg_1__ONC[33], result_reg_1__ONC[32], 
        result_reg_1_[31], result_reg_1_[30], result_reg_1_[29], 
        result_reg_1_[28], result_reg_1_[27], result_reg_1_[26], 
        result_reg_1_[25], result_reg_1_[24], result_reg_1_[23], 
        result_reg_1_[22], result_reg_1_[21], result_reg_1_[20], 
        result_reg_1_[19], result_reg_1_[18], result_reg_1_[17], 
        result_reg_1_[16], result_reg_1_[15], 
        legup_mult_unsigned_15_17_1_2_result[14], 
        legup_mult_unsigned_15_17_1_2_result[13], 
        legup_mult_unsigned_15_17_1_2_result[12], 
        legup_mult_unsigned_15_17_1_2_result[11], 
        legup_mult_unsigned_15_17_1_2_result[10], 
        legup_mult_unsigned_15_17_1_2_result[9], 
        legup_mult_unsigned_15_17_1_2_result[8], 
        legup_mult_unsigned_15_17_1_2_result[7], 
        legup_mult_unsigned_15_17_1_2_result[6], 
        legup_mult_unsigned_15_17_1_2_result[5], 
        legup_mult_unsigned_15_17_1_2_result[4], 
        legup_mult_unsigned_15_17_1_2_result[3], 
        legup_mult_unsigned_15_17_1_2_result[2], 
        legup_mult_unsigned_15_17_1_2_result[1], ALU_BB_2_add17_0_0}));
    VCC VCC_Z (.Y(VCC));
    CFG2 #( .INIT(4'hE) )  N_232_i (.A(a_clken), .B(reset), .Y(
        N_232_i_1z));
    GND GND_Z (.Y(GND));
    
endmodule


module ALU_legup_mult_15s_17s_32s_1s_UNSIGNED_0s(
       legup_mult_unsigned_15_17_1_2_result,
       b_read_data_a,
       a_read_data_a,
       a_clken,
       reset,
       N_232_i,
       ALU_BB_2_add17_0_0,
       reset_i,
       clk
    );
output [14:1] legup_mult_unsigned_15_17_1_2_result;
input  [31:17] b_read_data_a;
input  [16:0] a_read_data_a;
input  a_clken;
input  reset;
output N_232_i;
output ALU_BB_2_add17_0_0;
input  reset_i;
input  clk;

    wire GND, VCC;
    
    ALU_legup_mult_pipelined_15s_17s_32s_1s_UNSIGNED_0s_1s 
        \genblk1.legup_mult_pipelined_inst  (.a_read_data_a({
        a_read_data_a[16], a_read_data_a[15], a_read_data_a[14], 
        a_read_data_a[13], a_read_data_a[12], a_read_data_a[11], 
        a_read_data_a[10], a_read_data_a[9], a_read_data_a[8], 
        a_read_data_a[7], a_read_data_a[6], a_read_data_a[5], 
        a_read_data_a[4], a_read_data_a[3], a_read_data_a[2], 
        a_read_data_a[1], a_read_data_a[0]}), .b_read_data_a({
        b_read_data_a[31], b_read_data_a[30], b_read_data_a[29], 
        b_read_data_a[28], b_read_data_a[27], b_read_data_a[26], 
        b_read_data_a[25], b_read_data_a[24], b_read_data_a[23], 
        b_read_data_a[22], b_read_data_a[21], b_read_data_a[20], 
        b_read_data_a[19], b_read_data_a[18], b_read_data_a[17]}), 
        .legup_mult_unsigned_15_17_1_2_result({
        legup_mult_unsigned_15_17_1_2_result[14], 
        legup_mult_unsigned_15_17_1_2_result[13], 
        legup_mult_unsigned_15_17_1_2_result[12], 
        legup_mult_unsigned_15_17_1_2_result[11], 
        legup_mult_unsigned_15_17_1_2_result[10], 
        legup_mult_unsigned_15_17_1_2_result[9], 
        legup_mult_unsigned_15_17_1_2_result[8], 
        legup_mult_unsigned_15_17_1_2_result[7], 
        legup_mult_unsigned_15_17_1_2_result[6], 
        legup_mult_unsigned_15_17_1_2_result[5], 
        legup_mult_unsigned_15_17_1_2_result[4], 
        legup_mult_unsigned_15_17_1_2_result[3], 
        legup_mult_unsigned_15_17_1_2_result[2], 
        legup_mult_unsigned_15_17_1_2_result[1]}), .clk(clk), .reset_i(
        reset_i), .ALU_BB_2_add17_0_0(ALU_BB_2_add17_0_0), .N_232_i_1z(
        N_232_i), .reset(reset), .a_clken(a_clken));
    VCC VCC_Z (.Y(VCC));
    GND GND_Z (.Y(GND));
    
endmodule


module ALU_legup_mult_pipelined_17s_17s_34s_1s_UNSIGNED_0s_1s(
       a_read_data_a,
       b_read_data_a,
       legup_mult_unsigned_17_17_1_0_result,
       clk,
       N_232_i,
       reset_i
    );
input  [16:0] a_read_data_a;
input  [16:0] b_read_data_a;
output [31:0] legup_mult_unsigned_17_17_1_0_result;
input  clk;
input  N_232_i;
input  reset_i;

    wire [47:0] result_reg_1__NC;
    wire [33:32] result_reg_1_;
    wire [47:34] result_reg_1__ONC;
    wire OVFL_CARRYOUT, GND, VCC;
    
    VCC VCC_Z (.Y(VCC));
    MACC_PA \genblk1.result_reg[0]_mulonly_0[33:0]  (.A({GND, 
        b_read_data_a[16], b_read_data_a[15], b_read_data_a[14], 
        b_read_data_a[13], b_read_data_a[12], b_read_data_a[11], 
        b_read_data_a[10], b_read_data_a[9], b_read_data_a[8], 
        b_read_data_a[7], b_read_data_a[6], b_read_data_a[5], 
        b_read_data_a[4], b_read_data_a[3], b_read_data_a[2], 
        b_read_data_a[1], b_read_data_a[0]}), .AL_N(VCC), .ARSHFT17(
        GND), .ARSHFT17_AD_N(VCC), .ARSHFT17_BYPASS(VCC), .ARSHFT17_EN(
        VCC), .ARSHFT17_SD_N(GND), .ARSHFT17_SL_N(VCC), .A_BYPASS(VCC), 
        .A_EN(VCC), .A_SRST_N(VCC), .B({GND, a_read_data_a[16], 
        a_read_data_a[15], a_read_data_a[14], a_read_data_a[13], 
        a_read_data_a[12], a_read_data_a[11], a_read_data_a[10], 
        a_read_data_a[9], a_read_data_a[8], a_read_data_a[7], 
        a_read_data_a[6], a_read_data_a[5], a_read_data_a[4], 
        a_read_data_a[3], a_read_data_a[2], a_read_data_a[1], 
        a_read_data_a[0]}), .B_BYPASS(VCC), .B_EN(VCC), .B_SRST_N(VCC), 
        .C({GND, GND, GND, GND, GND, GND, GND, GND, GND, GND, GND, GND, 
        GND, GND, GND, GND, GND, GND, GND, GND, GND, GND, GND, GND, 
        GND, GND, GND, GND, GND, GND, GND, GND, GND, GND, GND, GND, 
        GND, GND, GND, GND, GND, GND, GND, GND, GND, GND, GND, GND}), 
        .CARRYIN(GND), .CDIN({GND, GND, GND, GND, GND, GND, GND, GND, 
        GND, GND, GND, GND, GND, GND, GND, GND, GND, GND, GND, GND, 
        GND, GND, GND, GND, GND, GND, GND, GND, GND, GND, GND, GND, 
        GND, GND, GND, GND, GND, GND, GND, GND, GND, GND, GND, GND, 
        GND, GND, GND, GND}), .CDIN_FDBK_SEL({GND, GND}), 
        .CDIN_FDBK_SEL_AD_N({VCC, VCC}), .CDIN_FDBK_SEL_BYPASS(VCC), 
        .CDIN_FDBK_SEL_EN(VCC), .CDIN_FDBK_SEL_SD_N({GND, GND}), 
        .CDIN_FDBK_SEL_SL_N(VCC), .CLK(clk), .C_ARST_N(VCC), .C_BYPASS(
        VCC), .C_EN(VCC), .C_SRST_N(VCC), .D({GND, GND, GND, GND, GND, 
        GND, GND, GND, GND, GND, GND, GND, GND, GND, GND, GND, GND, 
        GND}), .DOTP(GND), .D_ARST_N(VCC), .D_BYPASS(VCC), .D_EN(VCC), 
        .D_SRST_N(VCC), .OVFL_CARRYOUT_SEL(GND), .PASUB(GND), 
        .PASUB_AD_N(VCC), .PASUB_BYPASS(VCC), .PASUB_EN(VCC), 
        .PASUB_SD_N(GND), .PASUB_SL_N(VCC), .P_BYPASS(GND), .P_EN(
        N_232_i), .P_SRST_N(reset_i), .SIMD(GND), .SUB(GND), .SUB_AD_N(
        VCC), .SUB_BYPASS(VCC), .SUB_EN(VCC), .SUB_SD_N(VCC), 
        .SUB_SL_N(VCC), .CDOUT({result_reg_1__NC[47], 
        result_reg_1__NC[46], result_reg_1__NC[45], 
        result_reg_1__NC[44], result_reg_1__NC[43], 
        result_reg_1__NC[42], result_reg_1__NC[41], 
        result_reg_1__NC[40], result_reg_1__NC[39], 
        result_reg_1__NC[38], result_reg_1__NC[37], 
        result_reg_1__NC[36], result_reg_1__NC[35], 
        result_reg_1__NC[34], result_reg_1__NC[33], 
        result_reg_1__NC[32], result_reg_1__NC[31], 
        result_reg_1__NC[30], result_reg_1__NC[29], 
        result_reg_1__NC[28], result_reg_1__NC[27], 
        result_reg_1__NC[26], result_reg_1__NC[25], 
        result_reg_1__NC[24], result_reg_1__NC[23], 
        result_reg_1__NC[22], result_reg_1__NC[21], 
        result_reg_1__NC[20], result_reg_1__NC[19], 
        result_reg_1__NC[18], result_reg_1__NC[17], 
        result_reg_1__NC[16], result_reg_1__NC[15], 
        result_reg_1__NC[14], result_reg_1__NC[13], 
        result_reg_1__NC[12], result_reg_1__NC[11], 
        result_reg_1__NC[10], result_reg_1__NC[9], result_reg_1__NC[8], 
        result_reg_1__NC[7], result_reg_1__NC[6], result_reg_1__NC[5], 
        result_reg_1__NC[4], result_reg_1__NC[3], result_reg_1__NC[2], 
        result_reg_1__NC[1], result_reg_1__NC[0]}), .OVFL_CARRYOUT(
        OVFL_CARRYOUT), .P({result_reg_1__ONC[47], 
        result_reg_1__ONC[46], result_reg_1__ONC[45], 
        result_reg_1__ONC[44], result_reg_1__ONC[43], 
        result_reg_1__ONC[42], result_reg_1__ONC[41], 
        result_reg_1__ONC[40], result_reg_1__ONC[39], 
        result_reg_1__ONC[38], result_reg_1__ONC[37], 
        result_reg_1__ONC[36], result_reg_1__ONC[35], 
        result_reg_1__ONC[34], result_reg_1_[33], result_reg_1_[32], 
        legup_mult_unsigned_17_17_1_0_result[31], 
        legup_mult_unsigned_17_17_1_0_result[30], 
        legup_mult_unsigned_17_17_1_0_result[29], 
        legup_mult_unsigned_17_17_1_0_result[28], 
        legup_mult_unsigned_17_17_1_0_result[27], 
        legup_mult_unsigned_17_17_1_0_result[26], 
        legup_mult_unsigned_17_17_1_0_result[25], 
        legup_mult_unsigned_17_17_1_0_result[24], 
        legup_mult_unsigned_17_17_1_0_result[23], 
        legup_mult_unsigned_17_17_1_0_result[22], 
        legup_mult_unsigned_17_17_1_0_result[21], 
        legup_mult_unsigned_17_17_1_0_result[20], 
        legup_mult_unsigned_17_17_1_0_result[19], 
        legup_mult_unsigned_17_17_1_0_result[18], 
        legup_mult_unsigned_17_17_1_0_result[17], 
        legup_mult_unsigned_17_17_1_0_result[16], 
        legup_mult_unsigned_17_17_1_0_result[15], 
        legup_mult_unsigned_17_17_1_0_result[14], 
        legup_mult_unsigned_17_17_1_0_result[13], 
        legup_mult_unsigned_17_17_1_0_result[12], 
        legup_mult_unsigned_17_17_1_0_result[11], 
        legup_mult_unsigned_17_17_1_0_result[10], 
        legup_mult_unsigned_17_17_1_0_result[9], 
        legup_mult_unsigned_17_17_1_0_result[8], 
        legup_mult_unsigned_17_17_1_0_result[7], 
        legup_mult_unsigned_17_17_1_0_result[6], 
        legup_mult_unsigned_17_17_1_0_result[5], 
        legup_mult_unsigned_17_17_1_0_result[4], 
        legup_mult_unsigned_17_17_1_0_result[3], 
        legup_mult_unsigned_17_17_1_0_result[2], 
        legup_mult_unsigned_17_17_1_0_result[1], 
        legup_mult_unsigned_17_17_1_0_result[0]}));
    GND GND_Z (.Y(GND));
    
endmodule


module ALU_legup_mult_17s_17s_34s_1s_UNSIGNED_0s(
       legup_mult_unsigned_17_17_1_0_result,
       b_read_data_a,
       a_read_data_a,
       reset_i,
       N_232_i,
       clk
    );
output [31:0] legup_mult_unsigned_17_17_1_0_result;
input  [16:0] b_read_data_a;
input  [16:0] a_read_data_a;
input  reset_i;
input  N_232_i;
input  clk;

    wire GND, VCC;
    
    ALU_legup_mult_pipelined_17s_17s_34s_1s_UNSIGNED_0s_1s 
        \genblk1.legup_mult_pipelined_inst  (.a_read_data_a({
        a_read_data_a[16], a_read_data_a[15], a_read_data_a[14], 
        a_read_data_a[13], a_read_data_a[12], a_read_data_a[11], 
        a_read_data_a[10], a_read_data_a[9], a_read_data_a[8], 
        a_read_data_a[7], a_read_data_a[6], a_read_data_a[5], 
        a_read_data_a[4], a_read_data_a[3], a_read_data_a[2], 
        a_read_data_a[1], a_read_data_a[0]}), .b_read_data_a({
        b_read_data_a[16], b_read_data_a[15], b_read_data_a[14], 
        b_read_data_a[13], b_read_data_a[12], b_read_data_a[11], 
        b_read_data_a[10], b_read_data_a[9], b_read_data_a[8], 
        b_read_data_a[7], b_read_data_a[6], b_read_data_a[5], 
        b_read_data_a[4], b_read_data_a[3], b_read_data_a[2], 
        b_read_data_a[1], b_read_data_a[0]}), 
        .legup_mult_unsigned_17_17_1_0_result({
        legup_mult_unsigned_17_17_1_0_result[31], 
        legup_mult_unsigned_17_17_1_0_result[30], 
        legup_mult_unsigned_17_17_1_0_result[29], 
        legup_mult_unsigned_17_17_1_0_result[28], 
        legup_mult_unsigned_17_17_1_0_result[27], 
        legup_mult_unsigned_17_17_1_0_result[26], 
        legup_mult_unsigned_17_17_1_0_result[25], 
        legup_mult_unsigned_17_17_1_0_result[24], 
        legup_mult_unsigned_17_17_1_0_result[23], 
        legup_mult_unsigned_17_17_1_0_result[22], 
        legup_mult_unsigned_17_17_1_0_result[21], 
        legup_mult_unsigned_17_17_1_0_result[20], 
        legup_mult_unsigned_17_17_1_0_result[19], 
        legup_mult_unsigned_17_17_1_0_result[18], 
        legup_mult_unsigned_17_17_1_0_result[17], 
        legup_mult_unsigned_17_17_1_0_result[16], 
        legup_mult_unsigned_17_17_1_0_result[15], 
        legup_mult_unsigned_17_17_1_0_result[14], 
        legup_mult_unsigned_17_17_1_0_result[13], 
        legup_mult_unsigned_17_17_1_0_result[12], 
        legup_mult_unsigned_17_17_1_0_result[11], 
        legup_mult_unsigned_17_17_1_0_result[10], 
        legup_mult_unsigned_17_17_1_0_result[9], 
        legup_mult_unsigned_17_17_1_0_result[8], 
        legup_mult_unsigned_17_17_1_0_result[7], 
        legup_mult_unsigned_17_17_1_0_result[6], 
        legup_mult_unsigned_17_17_1_0_result[5], 
        legup_mult_unsigned_17_17_1_0_result[4], 
        legup_mult_unsigned_17_17_1_0_result[3], 
        legup_mult_unsigned_17_17_1_0_result[2], 
        legup_mult_unsigned_17_17_1_0_result[1], 
        legup_mult_unsigned_17_17_1_0_result[0]}), .clk(clk), .N_232_i(
        N_232_i), .reset_i(reset_i));
    VCC VCC_Z (.Y(VCC));
    GND GND_Z (.Y(GND));
    
endmodule


module ALU_ALU(
       result_write_data_a,
       result_address_a,
       a_address_a,
       a_read_data_a,
       b_read_data_a,
       cur_state_i_i_0,
       start,
       finish_1z,
       a_clken,
       result_write_en_a,
       a_read_en_a,
       clk,
       reset
    );
output [63:0] result_write_data_a;
output [6:0] result_address_a;
output [6:0] a_address_a;
input  [31:0] a_read_data_a;
input  [31:0] b_read_data_a;
output cur_state_i_i_0;
input  start;
output finish_1z;
output a_clken;
output result_write_en_a;
output a_read_en_a;
input  clk;
input  reset;

    wire [0:0] cur_state_i_Z;
    wire [2:0] for_loop_alu_cpp_24_5_num_active_iterations_Z;
    wire [2:0] SUM;
    wire [6:0] for_loop_alu_cpp_24_5_inductionVar_stage0_Z;
    wire [5:0] for_loop_alu_cpp_24_5_inductionVar_stage0_s;
    wire [6:6] for_loop_alu_cpp_24_5_inductionVar_stage0_s_Z;
    wire [2:2] cur_state_srsts_i_1;
    wire [1:1] cur_state_Z;
    wire [9:3] ALU_BB_2_addr18_reg_stage1_Z;
    wire [31:0] ALU_BB_2_add_reg_stage2_Z;
    wire [31:1] ALU_BB_2_add;
    wire [9:3] ALU_BB_2_addr18_reg_stage2_Z;
    wire [31:17] ALU_BB_2_add17;
    wire [31:0] legup_mult_unsigned_17_17_1_0_result;
    wire [14:1] ALU_BB_2_add17_0_0_Z;
    wire [14:0] legup_mult_unsigned_17_15_1_1_result;
    wire [14:1] legup_mult_unsigned_15_17_1_2_result;
    wire [5:0] for_loop_alu_cpp_24_5_inductionVar_stage0_cry_Z;
    wire [5:0] for_loop_alu_cpp_24_5_inductionVar_stage0_cry_Y;
    wire [6:6] for_loop_alu_cpp_24_5_inductionVar_stage0_s_FCO;
    wire [6:6] for_loop_alu_cpp_24_5_inductionVar_stage0_s_Y;
    wire [0:0] un1_for_loop_alu_cpp_24_5_num_active_iterations6_Z;
    wire reset_i, VCC, GND, 
        for_loop_alu_cpp_24_5_pipeline_finish_reg_Z, 
        for_loop_alu_cpp_24_5_pipeline_finish_reg_3_Z, 
        for_loop_alu_cpp_24_5_start_Z, 
        for_loop_alu_cpp_24_5_valid_bit_3_Z, 
        for_loop_alu_cpp_24_5_valid_bit_1_Z, 
        for_loop_alu_cpp_24_5_epilogue_Z, 
        for_loop_alu_cpp_24_5_epilogue_0_sqmuxa_Z, 
        un1_for_loop_alu_cpp_24_5_epilogue_1_sqmuxa_or, 
        for_loop_alu_cpp_24_5_active_Z, 
        for_loop_alu_cpp_24_5_pipeline_finishing_Z, 
        un1_for_loop_alu_cpp_24_5_active_1_sqmuxa_or, 
        un1_for_loop_alu_cpp_24_5_activate_pipeline_RNI97BRC_Z, 
        for_loop_alu_cpp_24_5_inductionVar_stage0e, N_235, 
        for_loop_alu_cpp_24_5_inductionVar_stage0_0_sqmuxa_Z, N_226_i, 
        finishce_Z, ALU_BB_2_add_0_cry_0_Y, ALU_BB_2_add_0_cry_0_Z, 
        ALU_BB_2_add_0_cry_0_S, ALU_BB_2_add_0_cry_1_Z, 
        ALU_BB_2_add_0_cry_1_Y, ALU_BB_2_add_0_cry_2_Z, 
        ALU_BB_2_add_0_cry_2_Y, ALU_BB_2_add_0_cry_3_Z, 
        ALU_BB_2_add_0_cry_3_Y, ALU_BB_2_add_0_cry_4_Z, 
        ALU_BB_2_add_0_cry_4_Y, ALU_BB_2_add_0_cry_5_Z, 
        ALU_BB_2_add_0_cry_5_Y, ALU_BB_2_add_0_cry_6_Z, 
        ALU_BB_2_add_0_cry_6_Y, ALU_BB_2_add_0_cry_7_Z, 
        ALU_BB_2_add_0_cry_7_Y, ALU_BB_2_add_0_cry_8_Z, 
        ALU_BB_2_add_0_cry_8_Y, ALU_BB_2_add_0_cry_9_Z, 
        ALU_BB_2_add_0_cry_9_Y, ALU_BB_2_add_0_cry_10_Z, 
        ALU_BB_2_add_0_cry_10_Y, ALU_BB_2_add_0_cry_11_Z, 
        ALU_BB_2_add_0_cry_11_Y, ALU_BB_2_add_0_cry_12_Z, 
        ALU_BB_2_add_0_cry_12_Y, ALU_BB_2_add_0_cry_13_Z, 
        ALU_BB_2_add_0_cry_13_Y, ALU_BB_2_add_0_cry_14_Z, 
        ALU_BB_2_add_0_cry_14_Y, ALU_BB_2_add_0_cry_15_Z, 
        ALU_BB_2_add_0_cry_15_Y, ALU_BB_2_add_0_cry_16_Z, 
        ALU_BB_2_add_0_cry_16_Y, ALU_BB_2_add_0_cry_17_Z, 
        ALU_BB_2_add_0_cry_17_Y, ALU_BB_2_add_0_cry_18_Z, 
        ALU_BB_2_add_0_cry_18_Y, ALU_BB_2_add_0_cry_19_Z, 
        ALU_BB_2_add_0_cry_19_Y, ALU_BB_2_add_0_cry_20_Z, 
        ALU_BB_2_add_0_cry_20_Y, ALU_BB_2_add_0_cry_21_Z, 
        ALU_BB_2_add_0_cry_21_Y, ALU_BB_2_add_0_cry_22_Z, 
        ALU_BB_2_add_0_cry_22_Y, ALU_BB_2_add_0_cry_23_Z, 
        ALU_BB_2_add_0_cry_23_Y, ALU_BB_2_add_0_cry_24_Z, 
        ALU_BB_2_add_0_cry_24_Y, ALU_BB_2_add_0_cry_25_Z, 
        ALU_BB_2_add_0_cry_25_Y, ALU_BB_2_add_0_cry_26_Z, 
        ALU_BB_2_add_0_cry_26_Y, ALU_BB_2_add_0_cry_27_Z, 
        ALU_BB_2_add_0_cry_27_Y, ALU_BB_2_add_0_cry_28_Z, 
        ALU_BB_2_add_0_cry_28_Y, ALU_BB_2_add_0_cry_29_Z, 
        ALU_BB_2_add_0_cry_29_Y, ALU_BB_2_add_0_s_31_FCO, 
        ALU_BB_2_add_0_s_31_Y, ALU_BB_2_add_0_cry_30_Z, 
        ALU_BB_2_add_0_cry_30_Y, ALU_BB_2_add17_0_cry_0_Z, 
        ALU_BB_2_add17_0_cry_0_S, ALU_BB_2_add17_0_cry_0_Y, 
        ALU_BB_2_add17_0_0_cry_0_Y, ALU_BB_2_add17_0_cry_1_Z, 
        ALU_BB_2_add17_0_cry_1_Y, ALU_BB_2_add17_0_cry_2_Z, 
        ALU_BB_2_add17_0_cry_2_Y, ALU_BB_2_add17_0_cry_3_Z, 
        ALU_BB_2_add17_0_cry_3_Y, ALU_BB_2_add17_0_cry_4_Z, 
        ALU_BB_2_add17_0_cry_4_Y, ALU_BB_2_add17_0_cry_5_Z, 
        ALU_BB_2_add17_0_cry_5_Y, ALU_BB_2_add17_0_cry_6_Z, 
        ALU_BB_2_add17_0_cry_6_Y, ALU_BB_2_add17_0_cry_7_Z, 
        ALU_BB_2_add17_0_cry_7_Y, ALU_BB_2_add17_0_cry_8_Z, 
        ALU_BB_2_add17_0_cry_8_Y, ALU_BB_2_add17_0_cry_9_Z, 
        ALU_BB_2_add17_0_cry_9_Y, ALU_BB_2_add17_0_cry_10_Z, 
        ALU_BB_2_add17_0_cry_10_Y, ALU_BB_2_add17_0_cry_11_Z, 
        ALU_BB_2_add17_0_cry_11_Y, ALU_BB_2_add17_0_cry_12_Z, 
        ALU_BB_2_add17_0_cry_12_Y, ALU_BB_2_add17_0_s_14_FCO, 
        ALU_BB_2_add17_0_s_14_Y, ALU_BB_2_add17_0_cry_13_Z, 
        ALU_BB_2_add17_0_cry_13_Y, ALU_BB_2_add17_0_0_cry_0_Z, 
        ALU_BB_2_add17_0_0_cry_0_S, ALU_BB_2_add17_0_0, 
        ALU_BB_2_add17_0_0_cry_1_Z, ALU_BB_2_add17_0_0_cry_1_Y, 
        ALU_BB_2_add17_0_0_cry_2_Z, ALU_BB_2_add17_0_0_cry_2_Y, 
        ALU_BB_2_add17_0_0_cry_3_Z, ALU_BB_2_add17_0_0_cry_3_Y, 
        ALU_BB_2_add17_0_0_cry_4_Z, ALU_BB_2_add17_0_0_cry_4_Y, 
        ALU_BB_2_add17_0_0_cry_5_Z, ALU_BB_2_add17_0_0_cry_5_Y, 
        ALU_BB_2_add17_0_0_cry_6_Z, ALU_BB_2_add17_0_0_cry_6_Y, 
        ALU_BB_2_add17_0_0_cry_7_Z, ALU_BB_2_add17_0_0_cry_7_Y, 
        ALU_BB_2_add17_0_0_cry_8_Z, ALU_BB_2_add17_0_0_cry_8_Y, 
        ALU_BB_2_add17_0_0_cry_9_Z, ALU_BB_2_add17_0_0_cry_9_Y, 
        ALU_BB_2_add17_0_0_cry_10_Z, ALU_BB_2_add17_0_0_cry_10_Y, 
        ALU_BB_2_add17_0_0_cry_11_Z, ALU_BB_2_add17_0_0_cry_11_Y, 
        ALU_BB_2_add17_0_0_cry_12_Z, ALU_BB_2_add17_0_0_cry_12_Y, 
        ALU_BB_2_add17_0_0_s_14_FCO, ALU_BB_2_add17_0_0_s_14_Y, 
        ALU_BB_2_add17_0_0_cry_13_Z, ALU_BB_2_add17_0_0_cry_13_Y, 
        for_loop_alu_cpp_24_5_inductionVar_stage0_s_24_FCO, 
        for_loop_alu_cpp_24_5_inductionVar_stage0_s_24_S, 
        for_loop_alu_cpp_24_5_inductionVar_stage0_s_24_Y, 
        for_loop_alu_cpp_24_5_start_2_Z, 
        for_loop_alu_cpp_24_5_pipeline_finishing_2_Z, 
        for_loop_alu_cpp_24_5_pipeline_exit_cond_3_Z, 
        un1_for_loop_alu_cpp_24_5_activate_pipeline_Z, 
        for_loop_alu_cpp_24_5_pipeline_exit_cond_Z, 
        for_loop_alu_cpp_24_5_num_active_iterations_0_sqmuxa_Z, CO1, 
        N_205, N_204, N_203, N_232_i;
    
    CFG2 #( .INIT(4'h8) )  \result_write_data_a_cZ[13]  (.A(
        ALU_BB_2_add_reg_stage2_Z[13]), .B(result_write_en_a), .Y(
        result_write_data_a[13]));
    CFG2 #( .INIT(4'h8) )  \result_write_data_a_cZ[4]  (.A(
        ALU_BB_2_add_reg_stage2_Z[4]), .B(result_write_en_a), .Y(
        result_write_data_a[4]));
    SLE for_loop_alu_cpp_24_5_valid_bit_2 (.D(
        for_loop_alu_cpp_24_5_valid_bit_1_Z), .CLK(clk), .EN(VCC), 
        .ALn(VCC), .ADn(VCC), .SLn(reset_i), .SD(GND), .LAT(GND), .Q(
        result_write_en_a));
    SLE \ALU_BB_2_add_reg_stage2[26]  (.D(ALU_BB_2_add[26]), .CLK(clk), 
        .EN(for_loop_alu_cpp_24_5_valid_bit_1_Z), .ALn(VCC), .ADn(VCC), 
        .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        ALU_BB_2_add_reg_stage2_Z[26]));
    ARI1 #( .INIT(20'h555AA) )  ALU_BB_2_add17_0_cry_13 (.A(
        ALU_BB_2_add17_0_0_Z[13]), .B(
        legup_mult_unsigned_17_17_1_0_result[30]), .C(GND), .D(GND), 
        .FCI(ALU_BB_2_add17_0_cry_12_Z), .S(ALU_BB_2_add17[30]), .Y(
        ALU_BB_2_add17_0_cry_13_Y), .FCO(ALU_BB_2_add17_0_cry_13_Z));
    ALU_legup_mult_17s_15s_32s_1s_UNSIGNED_0s 
        legup_mult_unsigned_17_15_1_1 (
        .legup_mult_unsigned_17_15_1_1_result({
        legup_mult_unsigned_17_15_1_1_result[14], 
        legup_mult_unsigned_17_15_1_1_result[13], 
        legup_mult_unsigned_17_15_1_1_result[12], 
        legup_mult_unsigned_17_15_1_1_result[11], 
        legup_mult_unsigned_17_15_1_1_result[10], 
        legup_mult_unsigned_17_15_1_1_result[9], 
        legup_mult_unsigned_17_15_1_1_result[8], 
        legup_mult_unsigned_17_15_1_1_result[7], 
        legup_mult_unsigned_17_15_1_1_result[6], 
        legup_mult_unsigned_17_15_1_1_result[5], 
        legup_mult_unsigned_17_15_1_1_result[4], 
        legup_mult_unsigned_17_15_1_1_result[3], 
        legup_mult_unsigned_17_15_1_1_result[2], 
        legup_mult_unsigned_17_15_1_1_result[1], 
        legup_mult_unsigned_17_15_1_1_result[0]}), .b_read_data_a({
        b_read_data_a[16], b_read_data_a[15], b_read_data_a[14], 
        b_read_data_a[13], b_read_data_a[12], b_read_data_a[11], 
        b_read_data_a[10], b_read_data_a[9], b_read_data_a[8], 
        b_read_data_a[7], b_read_data_a[6], b_read_data_a[5], 
        b_read_data_a[4], b_read_data_a[3], b_read_data_a[2], 
        b_read_data_a[1], b_read_data_a[0]}), .a_read_data_a({
        a_read_data_a[31], a_read_data_a[30], a_read_data_a[29], 
        a_read_data_a[28], a_read_data_a[27], a_read_data_a[26], 
        a_read_data_a[25], a_read_data_a[24], a_read_data_a[23], 
        a_read_data_a[22], a_read_data_a[21], a_read_data_a[20], 
        a_read_data_a[19], a_read_data_a[18], a_read_data_a[17]}), 
        .reset_i(reset_i), .N_232_i(N_232_i), .clk(clk));
    SLE for_loop_alu_cpp_24_5_epilogue (.D(
        for_loop_alu_cpp_24_5_epilogue_0_sqmuxa_Z), .CLK(clk), .EN(
        un1_for_loop_alu_cpp_24_5_epilogue_1_sqmuxa_or), .ALn(VCC), 
        .ADn(VCC), .SLn(reset_i), .SD(GND), .LAT(GND), .Q(
        for_loop_alu_cpp_24_5_epilogue_Z));
    SLE \ALU_BB_2_add_reg_stage2[22]  (.D(ALU_BB_2_add[22]), .CLK(clk), 
        .EN(for_loop_alu_cpp_24_5_valid_bit_1_Z), .ALn(VCC), .ADn(VCC), 
        .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        ALU_BB_2_add_reg_stage2_Z[22]));
    SLE \ALU_BB_2_add_reg_stage2[0]  (.D(ALU_BB_2_add_0_cry_0_Y), .CLK(
        clk), .EN(for_loop_alu_cpp_24_5_valid_bit_1_Z), .ALn(VCC), 
        .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        ALU_BB_2_add_reg_stage2_Z[0]));
    SLE \ALU_BB_2_addr18_reg_stage1[6]  (.D(
        for_loop_alu_cpp_24_5_inductionVar_stage0_Z[3]), .CLK(clk), 
        .EN(a_read_en_a), .ALn(VCC), .ADn(VCC), .SLn(VCC), .SD(GND), 
        .LAT(GND), .Q(ALU_BB_2_addr18_reg_stage1_Z[6]));
    CFG2 #( .INIT(4'h8) )  \result_write_data_a_cZ[1]  (.A(
        ALU_BB_2_add_reg_stage2_Z[1]), .B(result_write_en_a), .Y(
        result_write_data_a[1]));
    CFG2 #( .INIT(4'h8) )  \result_write_data_a_cZ[34]  (.A(
        legup_mult_unsigned_17_17_1_0_result[2]), .B(result_write_en_a)
        , .Y(result_write_data_a[34]));
    CFG3 #( .INIT(8'h04) )  
        un1_for_loop_alu_cpp_24_5_activate_pipeline (.A(
        for_loop_alu_cpp_24_5_active_Z), .B(start), .C(
        cur_state_i_Z[0]), .Y(
        un1_for_loop_alu_cpp_24_5_activate_pipeline_Z));
    ARI1 #( .INIT(20'h555AA) )  ALU_BB_2_add17_0_0_cry_10 (.A(
        legup_mult_unsigned_15_17_1_2_result[10]), .B(
        legup_mult_unsigned_17_15_1_1_result[10]), .C(GND), .D(GND), 
        .FCI(ALU_BB_2_add17_0_0_cry_9_Z), .S(ALU_BB_2_add17_0_0_Z[10]), 
        .Y(ALU_BB_2_add17_0_0_cry_10_Y), .FCO(
        ALU_BB_2_add17_0_0_cry_10_Z));
    ARI1 #( .INIT(20'h555AA) )  ALU_BB_2_add17_0_0_cry_1 (.A(
        legup_mult_unsigned_15_17_1_2_result[1]), .B(
        legup_mult_unsigned_17_15_1_1_result[1]), .C(GND), .D(GND), 
        .FCI(ALU_BB_2_add17_0_0_cry_0_Z), .S(ALU_BB_2_add17_0_0_Z[1]), 
        .Y(ALU_BB_2_add17_0_0_cry_1_Y), .FCO(
        ALU_BB_2_add17_0_0_cry_1_Z));
    CFG2 #( .INIT(4'h8) )  \result_write_data_a_cZ[8]  (.A(
        ALU_BB_2_add_reg_stage2_Z[8]), .B(result_write_en_a), .Y(
        result_write_data_a[8]));
    ARI1 #( .INIT(20'h555AA) )  ALU_BB_2_add17_0_cry_7 (.A(
        ALU_BB_2_add17_0_0_Z[7]), .B(
        legup_mult_unsigned_17_17_1_0_result[24]), .C(GND), .D(GND), 
        .FCI(ALU_BB_2_add17_0_cry_6_Z), .S(ALU_BB_2_add17[24]), .Y(
        ALU_BB_2_add17_0_cry_7_Y), .FCO(ALU_BB_2_add17_0_cry_7_Z));
    CFG2 #( .INIT(4'h8) )  \result_write_data_a_cZ[59]  (.A(
        ALU_BB_2_add17[27]), .B(result_write_en_a), .Y(
        result_write_data_a[59]));
    SLE \ALU_BB_2_add_reg_stage2[17]  (.D(ALU_BB_2_add[17]), .CLK(clk), 
        .EN(for_loop_alu_cpp_24_5_valid_bit_1_Z), .ALn(VCC), .ADn(VCC), 
        .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        ALU_BB_2_add_reg_stage2_Z[17]));
    CFG2 #( .INIT(4'h8) )  \result_write_data_a_cZ[19]  (.A(
        ALU_BB_2_add_reg_stage2_Z[19]), .B(result_write_en_a), .Y(
        result_write_data_a[19]));
    CFG2 #( .INIT(4'h8) )  \result_write_data_a_cZ[38]  (.A(
        legup_mult_unsigned_17_17_1_0_result[6]), .B(result_write_en_a)
        , .Y(result_write_data_a[38]));
    ARI1 #( .INIT(20'h555AA) )  ALU_BB_2_add_0_cry_2 (.A(
        a_read_data_a[2]), .B(b_read_data_a[2]), .C(GND), .D(GND), 
        .FCI(ALU_BB_2_add_0_cry_1_Z), .S(ALU_BB_2_add[2]), .Y(
        ALU_BB_2_add_0_cry_2_Y), .FCO(ALU_BB_2_add_0_cry_2_Z));
    CFG2 #( .INIT(4'h8) )  \result_write_data_a_cZ[33]  (.A(
        legup_mult_unsigned_17_17_1_0_result[1]), .B(result_write_en_a)
        , .Y(result_write_data_a[33]));
    ARI1 #( .INIT(20'h555AA) )  ALU_BB_2_add17_0_0_cry_3 (.A(
        legup_mult_unsigned_15_17_1_2_result[3]), .B(
        legup_mult_unsigned_17_15_1_1_result[3]), .C(GND), .D(GND), 
        .FCI(ALU_BB_2_add17_0_0_cry_2_Z), .S(ALU_BB_2_add17_0_0_Z[3]), 
        .Y(ALU_BB_2_add17_0_0_cry_3_Y), .FCO(
        ALU_BB_2_add17_0_0_cry_3_Z));
    SLE \for_loop_alu_cpp_24_5_num_active_iterations[0]  (.D(SUM[0]), 
        .CLK(clk), .EN(VCC), .ALn(VCC), .ADn(VCC), .SLn(reset_i), .SD(
        GND), .LAT(GND), .Q(
        for_loop_alu_cpp_24_5_num_active_iterations_Z[0]));
    SLE \ALU_BB_2_add_reg_stage2[8]  (.D(ALU_BB_2_add[8]), .CLK(clk), 
        .EN(for_loop_alu_cpp_24_5_valid_bit_1_Z), .ALn(VCC), .ADn(VCC), 
        .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        ALU_BB_2_add_reg_stage2_Z[8]));
    CFG2 #( .INIT(4'h8) )  \result_write_data_a_cZ[42]  (.A(
        legup_mult_unsigned_17_17_1_0_result[10]), .B(
        result_write_en_a), .Y(result_write_data_a[42]));
    SLE \for_loop_alu_cpp_24_5_inductionVar_stage0[2]  (.D(
        for_loop_alu_cpp_24_5_inductionVar_stage0_s[2]), .CLK(clk), 
        .EN(un1_for_loop_alu_cpp_24_5_activate_pipeline_RNI97BRC_Z), 
        .ALn(VCC), .ADn(VCC), .SLn(reset_i), .SD(GND), .LAT(GND), .Q(
        for_loop_alu_cpp_24_5_inductionVar_stage0_Z[2]));
    CFG2 #( .INIT(4'h8) )  \result_write_data_a_cZ[2]  (.A(
        ALU_BB_2_add_reg_stage2_Z[2]), .B(result_write_en_a), .Y(
        result_write_data_a[2]));
    CFG2 #( .INIT(4'h8) )  \result_write_data_a_cZ[20]  (.A(
        ALU_BB_2_add_reg_stage2_Z[20]), .B(result_write_en_a), .Y(
        result_write_data_a[20]));
    ARI1 #( .INIT(20'h555AA) )  ALU_BB_2_add_0_cry_12 (.A(
        a_read_data_a[12]), .B(b_read_data_a[12]), .C(GND), .D(GND), 
        .FCI(ALU_BB_2_add_0_cry_11_Z), .S(ALU_BB_2_add[12]), .Y(
        ALU_BB_2_add_0_cry_12_Y), .FCO(ALU_BB_2_add_0_cry_12_Z));
    ARI1 #( .INIT(20'h555AA) )  ALU_BB_2_add17_0_0_cry_0 (.A(
        ALU_BB_2_add17_0_0), .B(
        legup_mult_unsigned_17_15_1_1_result[0]), .C(GND), .D(GND), 
        .FCI(GND), .S(ALU_BB_2_add17_0_0_cry_0_S), .Y(
        ALU_BB_2_add17_0_0_cry_0_Y), .FCO(ALU_BB_2_add17_0_0_cry_0_Z));
    CFG3 #( .INIT(8'h96) )  
        \un1_for_loop_alu_cpp_24_5_num_active_iterations_0_1.SUM[2]  (
        .A(for_loop_alu_cpp_24_5_num_active_iterations_Z[2]), .B(
        for_loop_alu_cpp_24_5_num_active_iterations_0_sqmuxa_Z), .C(
        CO1), .Y(SUM[2]));
    CFG3 #( .INIT(8'h1F) )  for_loop_alu_cpp_24_5_pipeline_finishing (
        .A(for_loop_alu_cpp_24_5_pipeline_exit_cond_Z), .B(
        for_loop_alu_cpp_24_5_epilogue_Z), .C(
        for_loop_alu_cpp_24_5_pipeline_finishing_2_Z), .Y(
        for_loop_alu_cpp_24_5_pipeline_finishing_Z));
    CFG2 #( .INIT(4'h8) )  \result_write_data_a_cZ[9]  (.A(
        ALU_BB_2_add_reg_stage2_Z[9]), .B(result_write_en_a), .Y(
        result_write_data_a[9]));
    CFG2 #( .INIT(4'h8) )  \result_address_a_cZ[0]  (.A(
        ALU_BB_2_addr18_reg_stage2_Z[3]), .B(result_write_en_a), .Y(
        result_address_a[0]));
    ARI1 #( .INIT(20'h555AA) )  ALU_BB_2_add_0_cry_21 (.A(
        a_read_data_a[21]), .B(b_read_data_a[21]), .C(GND), .D(GND), 
        .FCI(ALU_BB_2_add_0_cry_20_Z), .S(ALU_BB_2_add[21]), .Y(
        ALU_BB_2_add_0_cry_21_Y), .FCO(ALU_BB_2_add_0_cry_21_Z));
    ARI1 #( .INIT(20'h555AA) )  ALU_BB_2_add_0_cry_26 (.A(
        a_read_data_a[26]), .B(b_read_data_a[26]), .C(GND), .D(GND), 
        .FCI(ALU_BB_2_add_0_cry_25_Z), .S(ALU_BB_2_add[26]), .Y(
        ALU_BB_2_add_0_cry_26_Y), .FCO(ALU_BB_2_add_0_cry_26_Z));
    CFG2 #( .INIT(4'h8) )  \result_write_data_a_cZ[39]  (.A(
        legup_mult_unsigned_17_17_1_0_result[7]), .B(result_write_en_a)
        , .Y(result_write_data_a[39]));
    ARI1 #( .INIT(20'h555AA) )  ALU_BB_2_add_0_cry_13 (.A(
        a_read_data_a[13]), .B(b_read_data_a[13]), .C(GND), .D(GND), 
        .FCI(ALU_BB_2_add_0_cry_12_Z), .S(ALU_BB_2_add[13]), .Y(
        ALU_BB_2_add_0_cry_13_Y), .FCO(ALU_BB_2_add_0_cry_13_Z));
    SLE \ALU_BB_2_addr18_reg_stage2[3]  (.D(
        ALU_BB_2_addr18_reg_stage1_Z[3]), .CLK(clk), .EN(
        for_loop_alu_cpp_24_5_valid_bit_1_Z), .ALn(VCC), .ADn(VCC), 
        .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        ALU_BB_2_addr18_reg_stage2_Z[3]));
    CFG2 #( .INIT(4'h8) )  \b_address_a[1]  (.A(
        for_loop_alu_cpp_24_5_inductionVar_stage0_Z[1]), .B(
        a_read_en_a), .Y(a_address_a[1]));
    SLE \ALU_BB_2_add_reg_stage2[18]  (.D(ALU_BB_2_add[18]), .CLK(clk), 
        .EN(for_loop_alu_cpp_24_5_valid_bit_1_Z), .ALn(VCC), .ADn(VCC), 
        .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        ALU_BB_2_add_reg_stage2_Z[18]));
    SLE \ALU_BB_2_add_reg_stage2[15]  (.D(ALU_BB_2_add[15]), .CLK(clk), 
        .EN(for_loop_alu_cpp_24_5_valid_bit_1_Z), .ALn(VCC), .ADn(VCC), 
        .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        ALU_BB_2_add_reg_stage2_Z[15]));
    CFG2 #( .INIT(4'h8) )  \b_address_a[6]  (.A(
        for_loop_alu_cpp_24_5_inductionVar_stage0_Z[6]), .B(
        a_read_en_a), .Y(a_address_a[6]));
    ARI1 #( .INIT(20'h48800) )  
        \for_loop_alu_cpp_24_5_inductionVar_stage0_s[6]  (.A(VCC), .B(
        for_loop_alu_cpp_24_5_inductionVar_stage0_Z[6]), .C(
        a_read_en_a), .D(GND), .FCI(
        for_loop_alu_cpp_24_5_inductionVar_stage0_cry_Z[5]), .S(
        for_loop_alu_cpp_24_5_inductionVar_stage0_s_Z[6]), .Y(
        for_loop_alu_cpp_24_5_inductionVar_stage0_s_Y[6]), .FCO(
        for_loop_alu_cpp_24_5_inductionVar_stage0_s_FCO[6]));
    ARI1 #( .INIT(20'h48800) )  
        \for_loop_alu_cpp_24_5_inductionVar_stage0_cry[0]  (.A(VCC), 
        .B(for_loop_alu_cpp_24_5_inductionVar_stage0_Z[0]), .C(
        a_read_en_a), .D(GND), .FCI(
        for_loop_alu_cpp_24_5_inductionVar_stage0_s_24_FCO), .S(
        for_loop_alu_cpp_24_5_inductionVar_stage0_s[0]), .Y(
        for_loop_alu_cpp_24_5_inductionVar_stage0_cry_Y[0]), .FCO(
        for_loop_alu_cpp_24_5_inductionVar_stage0_cry_Z[0]));
    CFG2 #( .INIT(4'h8) )  \result_write_data_a_cZ[50]  (.A(
        ALU_BB_2_add17[18]), .B(result_write_en_a), .Y(
        result_write_data_a[50]));
    SLE \ALU_BB_2_add_reg_stage2[7]  (.D(ALU_BB_2_add[7]), .CLK(clk), 
        .EN(for_loop_alu_cpp_24_5_valid_bit_1_Z), .ALn(VCC), .ADn(VCC), 
        .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        ALU_BB_2_add_reg_stage2_Z[7]));
    CFG2 #( .INIT(4'h8) )  \result_write_data_a_cZ[10]  (.A(
        ALU_BB_2_add_reg_stage2_Z[10]), .B(result_write_en_a), .Y(
        result_write_data_a[10]));
    CFG4 #( .INIT(16'h7500) )  \cur_state_RNO[2]  (.A(a_clken), .B(
        for_loop_alu_cpp_24_5_pipeline_finish_reg_Z), .C(
        for_loop_alu_cpp_24_5_pipeline_finishing_Z), .D(
        cur_state_srsts_i_1[2]), .Y(N_226_i));
    ARI1 #( .INIT(20'h555AA) )  ALU_BB_2_add17_0_0_cry_11 (.A(
        legup_mult_unsigned_15_17_1_2_result[11]), .B(
        legup_mult_unsigned_17_15_1_1_result[11]), .C(GND), .D(GND), 
        .FCI(ALU_BB_2_add17_0_0_cry_10_Z), .S(ALU_BB_2_add17_0_0_Z[11])
        , .Y(ALU_BB_2_add17_0_0_cry_11_Y), .FCO(
        ALU_BB_2_add17_0_0_cry_11_Z));
    CFG3 #( .INIT(8'h80) )  for_loop_alu_cpp_24_5_epilogue_0_sqmuxa (
        .A(for_loop_alu_cpp_24_5_active_Z), .B(
        for_loop_alu_cpp_24_5_pipeline_exit_cond_Z), .C(
        for_loop_alu_cpp_24_5_pipeline_finishing_Z), .Y(
        for_loop_alu_cpp_24_5_epilogue_0_sqmuxa_Z));
    ARI1 #( .INIT(20'h555AA) )  ALU_BB_2_add17_0_0_cry_2 (.A(
        legup_mult_unsigned_15_17_1_2_result[2]), .B(
        legup_mult_unsigned_17_15_1_1_result[2]), .C(GND), .D(GND), 
        .FCI(ALU_BB_2_add17_0_0_cry_1_Z), .S(ALU_BB_2_add17_0_0_Z[2]), 
        .Y(ALU_BB_2_add17_0_0_cry_2_Y), .FCO(
        ALU_BB_2_add17_0_0_cry_2_Z));
    ARI1 #( .INIT(20'h46600) )  ALU_BB_2_add_0_s_31 (.A(VCC), .B(
        a_read_data_a[31]), .C(b_read_data_a[31]), .D(GND), .FCI(
        ALU_BB_2_add_0_cry_30_Z), .S(ALU_BB_2_add[31]), .Y(
        ALU_BB_2_add_0_s_31_Y), .FCO(ALU_BB_2_add_0_s_31_FCO));
    ARI1 #( .INIT(20'h555AA) )  ALU_BB_2_add17_0_0_cry_7 (.A(
        legup_mult_unsigned_15_17_1_2_result[7]), .B(
        legup_mult_unsigned_17_15_1_1_result[7]), .C(GND), .D(GND), 
        .FCI(ALU_BB_2_add17_0_0_cry_6_Z), .S(ALU_BB_2_add17_0_0_Z[7]), 
        .Y(ALU_BB_2_add17_0_0_cry_7_Y), .FCO(
        ALU_BB_2_add17_0_0_cry_7_Z));
    SLE \ALU_BB_2_addr18_reg_stage1[4]  (.D(
        for_loop_alu_cpp_24_5_inductionVar_stage0_Z[1]), .CLK(clk), 
        .EN(a_read_en_a), .ALn(VCC), .ADn(VCC), .SLn(VCC), .SD(GND), 
        .LAT(GND), .Q(ALU_BB_2_addr18_reg_stage1_Z[4]));
    CFG2 #( .INIT(4'h8) )  \result_write_data_a_cZ[45]  (.A(
        legup_mult_unsigned_17_17_1_0_result[13]), .B(
        result_write_en_a), .Y(result_write_data_a[45]));
    CFG2 #( .INIT(4'h8) )  \result_write_data_a_cZ[63]  (.A(
        ALU_BB_2_add17[31]), .B(result_write_en_a), .Y(
        result_write_data_a[63]));
    ARI1 #( .INIT(20'h555AA) )  ALU_BB_2_add_0_cry_1 (.A(
        a_read_data_a[1]), .B(b_read_data_a[1]), .C(GND), .D(GND), 
        .FCI(ALU_BB_2_add_0_cry_0_Z), .S(ALU_BB_2_add[1]), .Y(
        ALU_BB_2_add_0_cry_1_Y), .FCO(ALU_BB_2_add_0_cry_1_Z));
    SLE \ALU_BB_2_addr18_reg_stage2[4]  (.D(
        ALU_BB_2_addr18_reg_stage1_Z[4]), .CLK(clk), .EN(
        for_loop_alu_cpp_24_5_valid_bit_1_Z), .ALn(VCC), .ADn(VCC), 
        .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        ALU_BB_2_addr18_reg_stage2_Z[4]));
    ARI1 #( .INIT(20'h555AA) )  ALU_BB_2_add17_0_cry_5 (.A(
        ALU_BB_2_add17_0_0_Z[5]), .B(
        legup_mult_unsigned_17_17_1_0_result[22]), .C(GND), .D(GND), 
        .FCI(ALU_BB_2_add17_0_cry_4_Z), .S(ALU_BB_2_add17[22]), .Y(
        ALU_BB_2_add17_0_cry_5_Y), .FCO(ALU_BB_2_add17_0_cry_5_Z));
    ARI1 #( .INIT(20'h555AA) )  ALU_BB_2_add_0_cry_7 (.A(
        a_read_data_a[7]), .B(b_read_data_a[7]), .C(GND), .D(GND), 
        .FCI(ALU_BB_2_add_0_cry_6_Z), .S(ALU_BB_2_add[7]), .Y(
        ALU_BB_2_add_0_cry_7_Y), .FCO(ALU_BB_2_add_0_cry_7_Z));
    CFG2 #( .INIT(4'h8) )  \result_write_data_a_cZ[22]  (.A(
        ALU_BB_2_add_reg_stage2_Z[22]), .B(result_write_en_a), .Y(
        result_write_data_a[22]));
    ARI1 #( .INIT(20'h555AA) )  ALU_BB_2_add_0_cry_4 (.A(
        a_read_data_a[4]), .B(b_read_data_a[4]), .C(GND), .D(GND), 
        .FCI(ALU_BB_2_add_0_cry_3_Z), .S(ALU_BB_2_add[4]), .Y(
        ALU_BB_2_add_0_cry_4_Y), .FCO(ALU_BB_2_add_0_cry_4_Z));
    ARI1 #( .INIT(20'h555AA) )  ALU_BB_2_add_0_cry_28 (.A(
        a_read_data_a[28]), .B(b_read_data_a[28]), .C(GND), .D(GND), 
        .FCI(ALU_BB_2_add_0_cry_27_Z), .S(ALU_BB_2_add[28]), .Y(
        ALU_BB_2_add_0_cry_28_Y), .FCO(ALU_BB_2_add_0_cry_28_Z));
    SLE \ALU_BB_2_addr18_reg_stage1[5]  (.D(
        for_loop_alu_cpp_24_5_inductionVar_stage0_Z[2]), .CLK(clk), 
        .EN(a_read_en_a), .ALn(VCC), .ADn(VCC), .SLn(VCC), .SD(GND), 
        .LAT(GND), .Q(ALU_BB_2_addr18_reg_stage1_Z[5]));
    CFG4 #( .INIT(16'hEE80) )  
        \un1_for_loop_alu_cpp_24_5_num_active_iterations_0_1.CO1  (.A(
        for_loop_alu_cpp_24_5_num_active_iterations_Z[0]), .B(
        for_loop_alu_cpp_24_5_num_active_iterations_Z[1]), .C(
        un1_for_loop_alu_cpp_24_5_num_active_iterations6_Z[0]), .D(
        for_loop_alu_cpp_24_5_num_active_iterations_0_sqmuxa_Z), .Y(
        CO1));
    SLE \ALU_BB_2_add_reg_stage2[2]  (.D(ALU_BB_2_add[2]), .CLK(clk), 
        .EN(for_loop_alu_cpp_24_5_valid_bit_1_Z), .ALn(VCC), .ADn(VCC), 
        .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        ALU_BB_2_add_reg_stage2_Z[2]));
    SLE \ALU_BB_2_add_reg_stage2[16]  (.D(ALU_BB_2_add[16]), .CLK(clk), 
        .EN(for_loop_alu_cpp_24_5_valid_bit_1_Z), .ALn(VCC), .ADn(VCC), 
        .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        ALU_BB_2_add_reg_stage2_Z[16]));
    ARI1 #( .INIT(20'h555AA) )  ALU_BB_2_add17_0_0_cry_9 (.A(
        legup_mult_unsigned_15_17_1_2_result[9]), .B(
        legup_mult_unsigned_17_15_1_1_result[9]), .C(GND), .D(GND), 
        .FCI(ALU_BB_2_add17_0_0_cry_8_Z), .S(ALU_BB_2_add17_0_0_Z[9]), 
        .Y(ALU_BB_2_add17_0_0_cry_9_Y), .FCO(
        ALU_BB_2_add17_0_0_cry_9_Z));
    SLE \cur_state[2]  (.D(N_226_i), .CLK(clk), .EN(VCC), .ALn(VCC), 
        .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(a_clken));
    CFG2 #( .INIT(4'h8) )  \result_write_data_a_cZ[30]  (.A(
        ALU_BB_2_add_reg_stage2_Z[30]), .B(result_write_en_a), .Y(
        result_write_data_a[30]));
    ARI1 #( .INIT(20'h4AA00) )  
        for_loop_alu_cpp_24_5_inductionVar_stage0_s_24 (.A(VCC), .B(
        a_read_en_a), .C(GND), .D(GND), .FCI(VCC), .S(
        for_loop_alu_cpp_24_5_inductionVar_stage0_s_24_S), .Y(
        for_loop_alu_cpp_24_5_inductionVar_stage0_s_24_Y), .FCO(
        for_loop_alu_cpp_24_5_inductionVar_stage0_s_24_FCO));
    SLE \ALU_BB_2_add_reg_stage2[12]  (.D(ALU_BB_2_add[12]), .CLK(clk), 
        .EN(for_loop_alu_cpp_24_5_valid_bit_1_Z), .ALn(VCC), .ADn(VCC), 
        .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        ALU_BB_2_add_reg_stage2_Z[12]));
    CFG2 #( .INIT(4'h8) )  \result_write_data_a_cZ[7]  (.A(
        ALU_BB_2_add_reg_stage2_Z[7]), .B(result_write_en_a), .Y(
        result_write_data_a[7]));
    ARI1 #( .INIT(20'h5CCAA) )  ALU_BB_2_add17_0_cry_0 (.A(VCC), .B(
        ALU_BB_2_add17_0_0_cry_0_Y), .C(ALU_BB_2_add17[17]), .D(GND), 
        .FCI(GND), .S(ALU_BB_2_add17_0_cry_0_S), .Y(
        ALU_BB_2_add17_0_cry_0_Y), .FCO(ALU_BB_2_add17_0_cry_0_Z));
    ARI1 #( .INIT(20'h555AA) )  ALU_BB_2_add_0_cry_11 (.A(
        a_read_data_a[11]), .B(b_read_data_a[11]), .C(GND), .D(GND), 
        .FCI(ALU_BB_2_add_0_cry_10_Z), .S(ALU_BB_2_add[11]), .Y(
        ALU_BB_2_add_0_cry_11_Y), .FCO(ALU_BB_2_add_0_cry_11_Z));
    ARI1 #( .INIT(20'h555AA) )  ALU_BB_2_add_0_cry_16 (.A(
        a_read_data_a[16]), .B(b_read_data_a[16]), .C(GND), .D(GND), 
        .FCI(ALU_BB_2_add_0_cry_15_Z), .S(ALU_BB_2_add[16]), .Y(
        ALU_BB_2_add_0_cry_16_Y), .FCO(ALU_BB_2_add_0_cry_16_Z));
    CFG4 #( .INIT(16'h8000) )  
        for_loop_alu_cpp_24_5_pipeline_exit_cond (.A(
        for_loop_alu_cpp_24_5_inductionVar_stage0_Z[0]), .B(
        for_loop_alu_cpp_24_5_inductionVar_stage0_Z[1]), .C(
        a_address_a[5]), .D(
        for_loop_alu_cpp_24_5_pipeline_exit_cond_3_Z), .Y(
        for_loop_alu_cpp_24_5_pipeline_exit_cond_Z));
    SLE \ALU_BB_2_add_reg_stage2[5]  (.D(ALU_BB_2_add[5]), .CLK(clk), 
        .EN(for_loop_alu_cpp_24_5_valid_bit_1_Z), .ALn(VCC), .ADn(VCC), 
        .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        ALU_BB_2_add_reg_stage2_Z[5]));
    SLE for_loop_alu_cpp_24_5_pipeline_finish_reg (.D(
        for_loop_alu_cpp_24_5_pipeline_finish_reg_3_Z), .CLK(clk), .EN(
        VCC), .ALn(VCC), .ADn(VCC), .SLn(reset_i), .SD(GND), .LAT(GND), 
        .Q(for_loop_alu_cpp_24_5_pipeline_finish_reg_Z));
    ARI1 #( .INIT(20'h555AA) )  ALU_BB_2_add17_0_cry_8 (.A(
        ALU_BB_2_add17_0_0_Z[8]), .B(
        legup_mult_unsigned_17_17_1_0_result[25]), .C(GND), .D(GND), 
        .FCI(ALU_BB_2_add17_0_cry_7_Z), .S(ALU_BB_2_add17[25]), .Y(
        ALU_BB_2_add17_0_cry_8_Y), .FCO(ALU_BB_2_add17_0_cry_8_Z));
    CFG2 #( .INIT(4'h8) )  \result_write_data_a_cZ[41]  (.A(
        legup_mult_unsigned_17_17_1_0_result[9]), .B(result_write_en_a)
        , .Y(result_write_data_a[41]));
    CFG2 #( .INIT(4'h8) )  \result_write_data_a_cZ[52]  (.A(
        ALU_BB_2_add17[20]), .B(result_write_en_a), .Y(
        result_write_data_a[52]));
    CFG2 #( .INIT(4'h8) )  \result_write_data_a_cZ[46]  (.A(
        legup_mult_unsigned_17_17_1_0_result[14]), .B(
        result_write_en_a), .Y(result_write_data_a[46]));
    SLE for_loop_alu_cpp_24_5_valid_bit_3 (.D(result_write_en_a), .CLK(
        clk), .EN(VCC), .ALn(VCC), .ADn(VCC), .SLn(reset_i), .SD(GND), 
        .LAT(GND), .Q(for_loop_alu_cpp_24_5_valid_bit_3_Z));
    CFG2 #( .INIT(4'h8) )  \result_write_data_a_cZ[12]  (.A(
        ALU_BB_2_add_reg_stage2_Z[12]), .B(result_write_en_a), .Y(
        result_write_data_a[12]));
    CFG3 #( .INIT(8'h04) )  
        for_loop_alu_cpp_24_5_num_active_iterations_0_sqmuxa (.A(reset)
        , .B(for_loop_alu_cpp_24_5_valid_bit_3_Z), .C(
        for_loop_alu_cpp_24_5_start_2_Z), .Y(
        for_loop_alu_cpp_24_5_num_active_iterations_0_sqmuxa_Z));
    ARI1 #( .INIT(20'h46600) )  ALU_BB_2_add17_0_0_s_14 (.A(VCC), .B(
        legup_mult_unsigned_15_17_1_2_result[14]), .C(
        legup_mult_unsigned_17_15_1_1_result[14]), .D(GND), .FCI(
        ALU_BB_2_add17_0_0_cry_13_Z), .S(ALU_BB_2_add17_0_0_Z[14]), .Y(
        ALU_BB_2_add17_0_0_s_14_Y), .FCO(ALU_BB_2_add17_0_0_s_14_FCO));
    CFG1 #( .INIT(2'h1) )  reset_i_0 (.A(reset), .Y(reset_i));
    CFG2 #( .INIT(4'h8) )  \result_write_data_a_cZ[0]  (.A(
        ALU_BB_2_add_reg_stage2_Z[0]), .B(result_write_en_a), .Y(
        result_write_data_a[0]));
    SLE for_loop_alu_cpp_24_5_valid_bit_1 (.D(
        for_loop_alu_cpp_24_5_inductionVar_stage0_0_sqmuxa_Z), .CLK(
        clk), .EN(VCC), .ALn(VCC), .ADn(VCC), .SLn(VCC), .SD(GND), 
        .LAT(GND), .Q(for_loop_alu_cpp_24_5_valid_bit_1_Z));
    CFG2 #( .INIT(4'hD) )  finishce (.A(a_clken), .B(cur_state_Z[1]), 
        .Y(finishce_Z));
    ARI1 #( .INIT(20'h555AA) )  ALU_BB_2_add_0_cry_27 (.A(
        a_read_data_a[27]), .B(b_read_data_a[27]), .C(GND), .D(GND), 
        .FCI(ALU_BB_2_add_0_cry_26_Z), .S(ALU_BB_2_add[27]), .Y(
        ALU_BB_2_add_0_cry_27_Y), .FCO(ALU_BB_2_add_0_cry_27_Z));
    CFG3 #( .INIT(8'hEF) )  for_loop_alu_cpp_24_5_active_RNO (.A(reset)
        , .B(un1_for_loop_alu_cpp_24_5_activate_pipeline_Z), .C(
        for_loop_alu_cpp_24_5_pipeline_finishing_Z), .Y(
        un1_for_loop_alu_cpp_24_5_active_1_sqmuxa_or));
    CFG4 #( .INIT(16'hF0F4) )  for_loop_alu_cpp_24_5_start_2 (.A(
        for_loop_alu_cpp_24_5_epilogue_Z), .B(
        for_loop_alu_cpp_24_5_active_Z), .C(
        un1_for_loop_alu_cpp_24_5_activate_pipeline_Z), .D(
        for_loop_alu_cpp_24_5_pipeline_exit_cond_Z), .Y(
        for_loop_alu_cpp_24_5_start_2_Z));
    SLE \cur_state[1]  (.D(N_235), .CLK(clk), .EN(VCC), .ALn(VCC), 
        .ADn(VCC), .SLn(reset_i), .SD(GND), .LAT(GND), .Q(
        cur_state_Z[1]));
    GND GND_Z (.Y(GND));
    SLE for_loop_alu_cpp_24_5_active (.D(
        for_loop_alu_cpp_24_5_pipeline_finishing_Z), .CLK(clk), .EN(
        un1_for_loop_alu_cpp_24_5_active_1_sqmuxa_or), .ALn(VCC), .ADn(
        VCC), .SLn(reset_i), .SD(GND), .LAT(GND), .Q(
        for_loop_alu_cpp_24_5_active_Z));
    CFG2 #( .INIT(4'h8) )  \result_write_data_a_cZ[25]  (.A(
        ALU_BB_2_add_reg_stage2_Z[25]), .B(result_write_en_a), .Y(
        result_write_data_a[25]));
    VCC VCC_Z (.Y(VCC));
    ARI1 #( .INIT(20'h48800) )  
        \for_loop_alu_cpp_24_5_inductionVar_stage0_cry[1]  (.A(VCC), 
        .B(for_loop_alu_cpp_24_5_inductionVar_stage0_Z[1]), .C(
        a_read_en_a), .D(GND), .FCI(
        for_loop_alu_cpp_24_5_inductionVar_stage0_cry_Z[0]), .S(
        for_loop_alu_cpp_24_5_inductionVar_stage0_s[1]), .Y(
        for_loop_alu_cpp_24_5_inductionVar_stage0_cry_Y[1]), .FCO(
        for_loop_alu_cpp_24_5_inductionVar_stage0_cry_Z[1]));
    SLE \ALU_BB_2_add_reg_stage2[30]  (.D(ALU_BB_2_add[30]), .CLK(clk), 
        .EN(for_loop_alu_cpp_24_5_valid_bit_1_Z), .ALn(VCC), .ADn(VCC), 
        .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        ALU_BB_2_add_reg_stage2_Z[30]));
    SLE \ALU_BB_2_add_reg_stage2[20]  (.D(ALU_BB_2_add[20]), .CLK(clk), 
        .EN(for_loop_alu_cpp_24_5_valid_bit_1_Z), .ALn(VCC), .ADn(VCC), 
        .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        ALU_BB_2_add_reg_stage2_Z[20]));
    ARI1 #( .INIT(20'h46600) )  ALU_BB_2_add17_0_s_14 (.A(VCC), .B(
        ALU_BB_2_add17_0_0_Z[14]), .C(
        legup_mult_unsigned_17_17_1_0_result[31]), .D(GND), .FCI(
        ALU_BB_2_add17_0_cry_13_Z), .S(ALU_BB_2_add17[31]), .Y(
        ALU_BB_2_add17_0_s_14_Y), .FCO(ALU_BB_2_add17_0_s_14_FCO));
    ARI1 #( .INIT(20'h555AA) )  ALU_BB_2_add_0_cry_20 (.A(
        a_read_data_a[20]), .B(b_read_data_a[20]), .C(GND), .D(GND), 
        .FCI(ALU_BB_2_add_0_cry_19_Z), .S(ALU_BB_2_add[20]), .Y(
        ALU_BB_2_add_0_cry_20_Y), .FCO(ALU_BB_2_add_0_cry_20_Z));
    CFG2 #( .INIT(4'h8) )  \result_write_data_a_cZ[32]  (.A(
        legup_mult_unsigned_17_17_1_0_result[0]), .B(result_write_en_a)
        , .Y(result_write_data_a[32]));
    CFG2 #( .INIT(4'h8) )  \result_address_a_cZ[4]  (.A(
        ALU_BB_2_addr18_reg_stage2_Z[7]), .B(result_write_en_a), .Y(
        result_address_a[4]));
    ARI1 #( .INIT(20'h555AA) )  ALU_BB_2_add_0_cry_29 (.A(
        a_read_data_a[29]), .B(b_read_data_a[29]), .C(GND), .D(GND), 
        .FCI(ALU_BB_2_add_0_cry_28_Z), .S(ALU_BB_2_add[29]), .Y(
        ALU_BB_2_add_0_cry_29_Y), .FCO(ALU_BB_2_add_0_cry_29_Z));
    ARI1 #( .INIT(20'h555AA) )  ALU_BB_2_add_0_cry_18 (.A(
        a_read_data_a[18]), .B(b_read_data_a[18]), .C(GND), .D(GND), 
        .FCI(ALU_BB_2_add_0_cry_17_Z), .S(ALU_BB_2_add[18]), .Y(
        ALU_BB_2_add_0_cry_18_Y), .FCO(ALU_BB_2_add_0_cry_18_Z));
    ARI1 #( .INIT(20'h48800) )  
        \for_loop_alu_cpp_24_5_inductionVar_stage0_cry[3]  (.A(VCC), 
        .B(for_loop_alu_cpp_24_5_inductionVar_stage0_Z[3]), .C(
        a_read_en_a), .D(GND), .FCI(
        for_loop_alu_cpp_24_5_inductionVar_stage0_cry_Z[2]), .S(
        for_loop_alu_cpp_24_5_inductionVar_stage0_s[3]), .Y(
        for_loop_alu_cpp_24_5_inductionVar_stage0_cry_Y[3]), .FCO(
        for_loop_alu_cpp_24_5_inductionVar_stage0_cry_Z[3]));
    CFG2 #( .INIT(4'h8) )  \result_write_data_a_cZ[60]  (.A(
        ALU_BB_2_add17[28]), .B(result_write_en_a), .Y(
        result_write_data_a[60]));
    CFG2 #( .INIT(4'h2) )  for_loop_alu_cpp_24_5_start (.A(
        for_loop_alu_cpp_24_5_start_2_Z), .B(reset), .Y(
        for_loop_alu_cpp_24_5_start_Z));
    SLE \ALU_BB_2_addr18_reg_stage1[8]  (.D(
        for_loop_alu_cpp_24_5_inductionVar_stage0_Z[5]), .CLK(clk), 
        .EN(a_read_en_a), .ALn(VCC), .ADn(VCC), .SLn(VCC), .SD(GND), 
        .LAT(GND), .Q(ALU_BB_2_addr18_reg_stage1_Z[8]));
    CFG4 #( .INIT(16'h3704) )  
        \un1_for_loop_alu_cpp_24_5_num_active_iterations6[0]  (.A(
        reset), .B(for_loop_alu_cpp_24_5_valid_bit_3_Z), .C(
        for_loop_alu_cpp_24_5_start_2_Z), .D(
        for_loop_alu_cpp_24_5_start_Z), .Y(
        un1_for_loop_alu_cpp_24_5_num_active_iterations6_Z[0]));
    SLE \ALU_BB_2_add_reg_stage2[9]  (.D(ALU_BB_2_add[9]), .CLK(clk), 
        .EN(for_loop_alu_cpp_24_5_valid_bit_1_Z), .ALn(VCC), .ADn(VCC), 
        .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        ALU_BB_2_add_reg_stage2_Z[9]));
    CFG2 #( .INIT(4'h8) )  \result_write_data_a_cZ[55]  (.A(
        ALU_BB_2_add17[23]), .B(result_write_en_a), .Y(
        result_write_data_a[55]));
    ARI1 #( .INIT(20'h555AA) )  ALU_BB_2_add_0_cry_24 (.A(
        a_read_data_a[24]), .B(b_read_data_a[24]), .C(GND), .D(GND), 
        .FCI(ALU_BB_2_add_0_cry_23_Z), .S(ALU_BB_2_add[24]), .Y(
        ALU_BB_2_add_0_cry_24_Y), .FCO(ALU_BB_2_add_0_cry_24_Z));
    CFG2 #( .INIT(4'h8) )  \result_write_data_a_cZ[15]  (.A(
        ALU_BB_2_add_reg_stage2_Z[15]), .B(result_write_en_a), .Y(
        result_write_data_a[15]));
    CFG4 #( .INIT(16'h936C) )  
        \un1_for_loop_alu_cpp_24_5_num_active_iterations_0_1.SUM[1]  (
        .A(for_loop_alu_cpp_24_5_num_active_iterations_Z[0]), .B(
        for_loop_alu_cpp_24_5_num_active_iterations_Z[1]), .C(
        un1_for_loop_alu_cpp_24_5_num_active_iterations6_Z[0]), .D(
        for_loop_alu_cpp_24_5_num_active_iterations_0_sqmuxa_Z), .Y(
        SUM[1]));
    SLE \for_loop_alu_cpp_24_5_num_active_iterations[1]  (.D(SUM[1]), 
        .CLK(clk), .EN(VCC), .ALn(VCC), .ADn(VCC), .SLn(reset_i), .SD(
        GND), .LAT(GND), .Q(
        for_loop_alu_cpp_24_5_num_active_iterations_Z[1]));
    CFG2 #( .INIT(4'h8) )  \result_write_data_a_cZ[21]  (.A(
        ALU_BB_2_add_reg_stage2_Z[21]), .B(result_write_en_a), .Y(
        result_write_data_a[21]));
    ARI1 #( .INIT(20'h555AA) )  ALU_BB_2_add_0_cry_25 (.A(
        a_read_data_a[25]), .B(b_read_data_a[25]), .C(GND), .D(GND), 
        .FCI(ALU_BB_2_add_0_cry_24_Z), .S(ALU_BB_2_add[25]), .Y(
        ALU_BB_2_add_0_cry_25_Y), .FCO(ALU_BB_2_add_0_cry_25_Z));
    CFG2 #( .INIT(4'h8) )  \result_write_data_a_cZ[26]  (.A(
        ALU_BB_2_add_reg_stage2_Z[26]), .B(result_write_en_a), .Y(
        result_write_data_a[26]));
    ARI1 #( .INIT(20'h555AA) )  ALU_BB_2_add17_0_cry_12 (.A(
        ALU_BB_2_add17_0_0_Z[12]), .B(
        legup_mult_unsigned_17_17_1_0_result[29]), .C(GND), .D(GND), 
        .FCI(ALU_BB_2_add17_0_cry_11_Z), .S(ALU_BB_2_add17[29]), .Y(
        ALU_BB_2_add17_0_cry_12_Y), .FCO(ALU_BB_2_add17_0_cry_12_Z));
    ARI1 #( .INIT(20'h555AA) )  ALU_BB_2_add17_0_cry_10 (.A(
        ALU_BB_2_add17_0_0_Z[10]), .B(
        legup_mult_unsigned_17_17_1_0_result[27]), .C(GND), .D(GND), 
        .FCI(ALU_BB_2_add17_0_cry_9_Z), .S(ALU_BB_2_add17[27]), .Y(
        ALU_BB_2_add17_0_cry_10_Y), .FCO(ALU_BB_2_add17_0_cry_10_Z));
    ARI1 #( .INIT(20'h555AA) )  ALU_BB_2_add17_0_cry_4 (.A(
        ALU_BB_2_add17_0_0_Z[4]), .B(
        legup_mult_unsigned_17_17_1_0_result[21]), .C(GND), .D(GND), 
        .FCI(ALU_BB_2_add17_0_cry_3_Z), .S(ALU_BB_2_add17[21]), .Y(
        ALU_BB_2_add17_0_cry_4_Y), .FCO(ALU_BB_2_add17_0_cry_4_Z));
    ARI1 #( .INIT(20'h555AA) )  ALU_BB_2_add_0_cry_3 (.A(
        a_read_data_a[3]), .B(b_read_data_a[3]), .C(GND), .D(GND), 
        .FCI(ALU_BB_2_add_0_cry_2_Z), .S(ALU_BB_2_add[3]), .Y(
        ALU_BB_2_add_0_cry_3_Y), .FCO(ALU_BB_2_add_0_cry_3_Z));
    SLE \cur_state_i[0]  (.D(cur_state_srsts_i_1[2]), .CLK(clk), .EN(
        VCC), .ALn(VCC), .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        cur_state_i_Z[0]));
    CFG2 #( .INIT(4'h8) )  \b_address_a[3]  (.A(
        for_loop_alu_cpp_24_5_inductionVar_stage0_Z[3]), .B(
        a_read_en_a), .Y(a_address_a[3]));
    CFG2 #( .INIT(4'h8) )  \result_write_data_a_cZ[47]  (.A(
        legup_mult_unsigned_17_17_1_0_result[15]), .B(
        result_write_en_a), .Y(result_write_data_a[47]));
    ALU_legup_mult_15s_17s_32s_1s_UNSIGNED_0s 
        legup_mult_unsigned_15_17_1_2 (
        .legup_mult_unsigned_15_17_1_2_result({
        legup_mult_unsigned_15_17_1_2_result[14], 
        legup_mult_unsigned_15_17_1_2_result[13], 
        legup_mult_unsigned_15_17_1_2_result[12], 
        legup_mult_unsigned_15_17_1_2_result[11], 
        legup_mult_unsigned_15_17_1_2_result[10], 
        legup_mult_unsigned_15_17_1_2_result[9], 
        legup_mult_unsigned_15_17_1_2_result[8], 
        legup_mult_unsigned_15_17_1_2_result[7], 
        legup_mult_unsigned_15_17_1_2_result[6], 
        legup_mult_unsigned_15_17_1_2_result[5], 
        legup_mult_unsigned_15_17_1_2_result[4], 
        legup_mult_unsigned_15_17_1_2_result[3], 
        legup_mult_unsigned_15_17_1_2_result[2], 
        legup_mult_unsigned_15_17_1_2_result[1]}), .b_read_data_a({
        b_read_data_a[31], b_read_data_a[30], b_read_data_a[29], 
        b_read_data_a[28], b_read_data_a[27], b_read_data_a[26], 
        b_read_data_a[25], b_read_data_a[24], b_read_data_a[23], 
        b_read_data_a[22], b_read_data_a[21], b_read_data_a[20], 
        b_read_data_a[19], b_read_data_a[18], b_read_data_a[17]}), 
        .a_read_data_a({a_read_data_a[16], a_read_data_a[15], 
        a_read_data_a[14], a_read_data_a[13], a_read_data_a[12], 
        a_read_data_a[11], a_read_data_a[10], a_read_data_a[9], 
        a_read_data_a[8], a_read_data_a[7], a_read_data_a[6], 
        a_read_data_a[5], a_read_data_a[4], a_read_data_a[3], 
        a_read_data_a[2], a_read_data_a[1], a_read_data_a[0]}), 
        .a_clken(a_clken), .reset(reset), .N_232_i(N_232_i), 
        .ALU_BB_2_add17_0_0(ALU_BB_2_add17_0_0), .reset_i(reset_i), 
        .clk(clk));
    SLE \for_loop_alu_cpp_24_5_inductionVar_stage0[0]  (.D(
        for_loop_alu_cpp_24_5_inductionVar_stage0_s[0]), .CLK(clk), 
        .EN(un1_for_loop_alu_cpp_24_5_activate_pipeline_RNI97BRC_Z), 
        .ALn(VCC), .ADn(VCC), .SLn(reset_i), .SD(GND), .LAT(GND), .Q(
        for_loop_alu_cpp_24_5_inductionVar_stage0_Z[0]));
    ARI1 #( .INIT(20'h555AA) )  ALU_BB_2_add_0_cry_17 (.A(
        a_read_data_a[17]), .B(b_read_data_a[17]), .C(GND), .D(GND), 
        .FCI(ALU_BB_2_add_0_cry_16_Z), .S(ALU_BB_2_add[17]), .Y(
        ALU_BB_2_add_0_cry_17_Y), .FCO(ALU_BB_2_add_0_cry_17_Z));
    ARI1 #( .INIT(20'h48800) )  
        \for_loop_alu_cpp_24_5_inductionVar_stage0_cry[2]  (.A(VCC), 
        .B(for_loop_alu_cpp_24_5_inductionVar_stage0_Z[2]), .C(
        a_read_en_a), .D(GND), .FCI(
        for_loop_alu_cpp_24_5_inductionVar_stage0_cry_Z[1]), .S(
        for_loop_alu_cpp_24_5_inductionVar_stage0_s[2]), .Y(
        for_loop_alu_cpp_24_5_inductionVar_stage0_cry_Y[2]), .FCO(
        for_loop_alu_cpp_24_5_inductionVar_stage0_cry_Z[2]));
    SLE \ALU_BB_2_addr18_reg_stage2[5]  (.D(
        ALU_BB_2_addr18_reg_stage1_Z[5]), .CLK(clk), .EN(
        for_loop_alu_cpp_24_5_valid_bit_1_Z), .ALn(VCC), .ADn(VCC), 
        .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        ALU_BB_2_addr18_reg_stage2_Z[5]));
    ARI1 #( .INIT(20'h555AA) )  ALU_BB_2_add17_0_cry_3 (.A(
        ALU_BB_2_add17_0_0_Z[3]), .B(
        legup_mult_unsigned_17_17_1_0_result[20]), .C(GND), .D(GND), 
        .FCI(ALU_BB_2_add17_0_cry_2_Z), .S(ALU_BB_2_add17[20]), .Y(
        ALU_BB_2_add17_0_cry_3_Y), .FCO(ALU_BB_2_add17_0_cry_3_Z));
    ARI1 #( .INIT(20'h555AA) )  ALU_BB_2_add17_0_cry_2 (.A(
        ALU_BB_2_add17_0_0_Z[2]), .B(
        legup_mult_unsigned_17_17_1_0_result[19]), .C(GND), .D(GND), 
        .FCI(ALU_BB_2_add17_0_cry_1_Z), .S(ALU_BB_2_add17[19]), .Y(
        ALU_BB_2_add17_0_cry_2_Y), .FCO(ALU_BB_2_add17_0_cry_2_Z));
    CFG2 #( .INIT(4'h8) )  \result_write_data_a_cZ[35]  (.A(
        legup_mult_unsigned_17_17_1_0_result[3]), .B(result_write_en_a)
        , .Y(result_write_data_a[35]));
    SLE \ALU_BB_2_add_reg_stage2[24]  (.D(ALU_BB_2_add[24]), .CLK(clk), 
        .EN(for_loop_alu_cpp_24_5_valid_bit_1_Z), .ALn(VCC), .ADn(VCC), 
        .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        ALU_BB_2_add_reg_stage2_Z[24]));
    CFG2 #( .INIT(4'h8) )  \result_write_data_a_cZ[51]  (.A(
        ALU_BB_2_add17[19]), .B(result_write_en_a), .Y(
        result_write_data_a[51]));
    SLE \ALU_BB_2_add_reg_stage2[31]  (.D(ALU_BB_2_add[31]), .CLK(clk), 
        .EN(for_loop_alu_cpp_24_5_valid_bit_1_Z), .ALn(VCC), .ADn(VCC), 
        .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        ALU_BB_2_add_reg_stage2_Z[31]));
    CFG2 #( .INIT(4'h8) )  \result_write_data_a_cZ[56]  (.A(
        ALU_BB_2_add17[24]), .B(result_write_en_a), .Y(
        result_write_data_a[56]));
    SLE \for_loop_alu_cpp_24_5_inductionVar_stage0[1]  (.D(
        for_loop_alu_cpp_24_5_inductionVar_stage0_s[1]), .CLK(clk), 
        .EN(un1_for_loop_alu_cpp_24_5_activate_pipeline_RNI97BRC_Z), 
        .ALn(VCC), .ADn(VCC), .SLn(reset_i), .SD(GND), .LAT(GND), .Q(
        for_loop_alu_cpp_24_5_inductionVar_stage0_Z[1]));
    CFG2 #( .INIT(4'h8) )  \b_address_a[5]  (.A(a_read_en_a), .B(
        for_loop_alu_cpp_24_5_inductionVar_stage0_Z[5]), .Y(
        a_address_a[5]));
    CFG2 #( .INIT(4'h8) )  \result_write_data_a_cZ[11]  (.A(
        ALU_BB_2_add_reg_stage2_Z[11]), .B(result_write_en_a), .Y(
        result_write_data_a[11]));
    SLE \ALU_BB_2_add_reg_stage2[21]  (.D(ALU_BB_2_add[21]), .CLK(clk), 
        .EN(for_loop_alu_cpp_24_5_valid_bit_1_Z), .ALn(VCC), .ADn(VCC), 
        .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        ALU_BB_2_add_reg_stage2_Z[21]));
    ARI1 #( .INIT(20'h555AA) )  ALU_BB_2_add_0_cry_6 (.A(
        a_read_data_a[6]), .B(b_read_data_a[6]), .C(GND), .D(GND), 
        .FCI(ALU_BB_2_add_0_cry_5_Z), .S(ALU_BB_2_add[6]), .Y(
        ALU_BB_2_add_0_cry_6_Y), .FCO(ALU_BB_2_add_0_cry_6_Z));
    CFG4 #( .INIT(16'h0002) )  
        for_loop_alu_cpp_24_5_pipeline_exit_cond_3 (.A(
        for_loop_alu_cpp_24_5_inductionVar_stage0_Z[6]), .B(
        for_loop_alu_cpp_24_5_inductionVar_stage0_Z[4]), .C(
        for_loop_alu_cpp_24_5_inductionVar_stage0_Z[3]), .D(
        for_loop_alu_cpp_24_5_inductionVar_stage0_Z[2]), .Y(
        for_loop_alu_cpp_24_5_pipeline_exit_cond_3_Z));
    SLE finish (.D(cur_state_Z[1]), .CLK(clk), .EN(finishce_Z), .ALn(
        VCC), .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(finish_1z));
    CFG2 #( .INIT(4'h8) )  \result_write_data_a_cZ[16]  (.A(
        ALU_BB_2_add_reg_stage2_Z[16]), .B(result_write_en_a), .Y(
        result_write_data_a[16]));
    SLE \ALU_BB_2_add_reg_stage2[29]  (.D(ALU_BB_2_add[29]), .CLK(clk), 
        .EN(for_loop_alu_cpp_24_5_valid_bit_1_Z), .ALn(VCC), .ADn(VCC), 
        .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        ALU_BB_2_add_reg_stage2_Z[29]));
    SLE \ALU_BB_2_add_reg_stage2[23]  (.D(ALU_BB_2_add[23]), .CLK(clk), 
        .EN(for_loop_alu_cpp_24_5_valid_bit_1_Z), .ALn(VCC), .ADn(VCC), 
        .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        ALU_BB_2_add_reg_stage2_Z[23]));
    CFG2 #( .INIT(4'h8) )  \result_write_data_a_cZ[62]  (.A(
        ALU_BB_2_add17[30]), .B(result_write_en_a), .Y(
        result_write_data_a[62]));
    CFG2 #( .INIT(4'h8) )  \b_address_a[2]  (.A(
        for_loop_alu_cpp_24_5_inductionVar_stage0_Z[2]), .B(
        a_read_en_a), .Y(a_address_a[2]));
    CFG2 #( .INIT(4'h8) )  \result_write_data_a_cZ[44]  (.A(
        legup_mult_unsigned_17_17_1_0_result[12]), .B(
        result_write_en_a), .Y(result_write_data_a[44]));
    ARI1 #( .INIT(20'h555AA) )  ALU_BB_2_add_0_cry_8 (.A(
        a_read_data_a[8]), .B(b_read_data_a[8]), .C(GND), .D(GND), 
        .FCI(ALU_BB_2_add_0_cry_7_Z), .S(ALU_BB_2_add[8]), .Y(
        ALU_BB_2_add_0_cry_8_Y), .FCO(ALU_BB_2_add_0_cry_8_Z));
    ARI1 #( .INIT(20'h555AA) )  ALU_BB_2_add_0_cry_10 (.A(
        a_read_data_a[10]), .B(b_read_data_a[10]), .C(GND), .D(GND), 
        .FCI(ALU_BB_2_add_0_cry_9_Z), .S(ALU_BB_2_add[10]), .Y(
        ALU_BB_2_add_0_cry_10_Y), .FCO(ALU_BB_2_add_0_cry_10_Z));
    ARI1 #( .INIT(20'h555AA) )  ALU_BB_2_add17_0_0_cry_6 (.A(
        legup_mult_unsigned_15_17_1_2_result[6]), .B(
        legup_mult_unsigned_17_15_1_1_result[6]), .C(GND), .D(GND), 
        .FCI(ALU_BB_2_add17_0_0_cry_5_Z), .S(ALU_BB_2_add17_0_0_Z[6]), 
        .Y(ALU_BB_2_add17_0_0_cry_6_Y), .FCO(
        ALU_BB_2_add17_0_0_cry_6_Z));
    SLE \ALU_BB_2_add_reg_stage2[4]  (.D(ALU_BB_2_add[4]), .CLK(clk), 
        .EN(for_loop_alu_cpp_24_5_valid_bit_1_Z), .ALn(VCC), .ADn(VCC), 
        .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        ALU_BB_2_add_reg_stage2_Z[4]));
    CFG4 #( .INIT(16'hFBF3) )  for_loop_alu_cpp_24_5_epilogue_RNO (.A(
        for_loop_alu_cpp_24_5_pipeline_exit_cond_Z), .B(
        for_loop_alu_cpp_24_5_pipeline_finishing_Z), .C(reset), .D(
        for_loop_alu_cpp_24_5_active_Z), .Y(
        un1_for_loop_alu_cpp_24_5_epilogue_1_sqmuxa_or));
    ARI1 #( .INIT(20'h555AA) )  ALU_BB_2_add_0_cry_19 (.A(
        a_read_data_a[19]), .B(b_read_data_a[19]), .C(GND), .D(GND), 
        .FCI(ALU_BB_2_add_0_cry_18_Z), .S(ALU_BB_2_add[19]), .Y(
        ALU_BB_2_add_0_cry_19_Y), .FCO(ALU_BB_2_add_0_cry_19_Z));
    SLE \for_loop_alu_cpp_24_5_inductionVar_stage0[5]  (.D(
        for_loop_alu_cpp_24_5_inductionVar_stage0_s[5]), .CLK(clk), 
        .EN(un1_for_loop_alu_cpp_24_5_activate_pipeline_RNI97BRC_Z), 
        .ALn(VCC), .ADn(VCC), .SLn(reset_i), .SD(GND), .LAT(GND), .Q(
        for_loop_alu_cpp_24_5_inductionVar_stage0_Z[5]));
    CFG2 #( .INIT(4'h8) )  \result_write_data_a_cZ[5]  (.A(
        ALU_BB_2_add_reg_stage2_Z[5]), .B(result_write_en_a), .Y(
        result_write_data_a[5]));
    ARI1 #( .INIT(20'h555AA) )  ALU_BB_2_add_0_cry_0 (.A(
        a_read_data_a[0]), .B(b_read_data_a[0]), .C(GND), .D(GND), 
        .FCI(GND), .S(ALU_BB_2_add_0_cry_0_S), .Y(
        ALU_BB_2_add_0_cry_0_Y), .FCO(ALU_BB_2_add_0_cry_0_Z));
    SLE \ALU_BB_2_addr18_reg_stage2[6]  (.D(
        ALU_BB_2_addr18_reg_stage1_Z[6]), .CLK(clk), .EN(
        for_loop_alu_cpp_24_5_valid_bit_1_Z), .ALn(VCC), .ADn(VCC), 
        .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        ALU_BB_2_addr18_reg_stage2_Z[6]));
    ARI1 #( .INIT(20'h555AA) )  ALU_BB_2_add17_0_cry_1 (.A(
        ALU_BB_2_add17_0_0_Z[1]), .B(
        legup_mult_unsigned_17_17_1_0_result[18]), .C(GND), .D(GND), 
        .FCI(ALU_BB_2_add17_0_cry_0_Z), .S(ALU_BB_2_add17[18]), .Y(
        ALU_BB_2_add17_0_cry_1_Y), .FCO(ALU_BB_2_add17_0_cry_1_Z));
    SLE \ALU_BB_2_addr18_reg_stage2[9]  (.D(
        ALU_BB_2_addr18_reg_stage1_Z[9]), .CLK(clk), .EN(
        for_loop_alu_cpp_24_5_valid_bit_1_Z), .ALn(VCC), .ADn(VCC), 
        .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        ALU_BB_2_addr18_reg_stage2_Z[9]));
    CFG2 #( .INIT(4'hE) )  
        un1_for_loop_alu_cpp_24_5_activate_pipeline_RNI6KQA8 (.A(
        un1_for_loop_alu_cpp_24_5_activate_pipeline_Z), .B(a_read_en_a)
        , .Y(for_loop_alu_cpp_24_5_inductionVar_stage0e));
    ALU_legup_mult_17s_17s_34s_1s_UNSIGNED_0s 
        legup_mult_unsigned_17_17_1_0 (
        .legup_mult_unsigned_17_17_1_0_result({
        legup_mult_unsigned_17_17_1_0_result[31], 
        legup_mult_unsigned_17_17_1_0_result[30], 
        legup_mult_unsigned_17_17_1_0_result[29], 
        legup_mult_unsigned_17_17_1_0_result[28], 
        legup_mult_unsigned_17_17_1_0_result[27], 
        legup_mult_unsigned_17_17_1_0_result[26], 
        legup_mult_unsigned_17_17_1_0_result[25], 
        legup_mult_unsigned_17_17_1_0_result[24], 
        legup_mult_unsigned_17_17_1_0_result[23], 
        legup_mult_unsigned_17_17_1_0_result[22], 
        legup_mult_unsigned_17_17_1_0_result[21], 
        legup_mult_unsigned_17_17_1_0_result[20], 
        legup_mult_unsigned_17_17_1_0_result[19], 
        legup_mult_unsigned_17_17_1_0_result[18], 
        legup_mult_unsigned_17_17_1_0_result[17], 
        legup_mult_unsigned_17_17_1_0_result[16], 
        legup_mult_unsigned_17_17_1_0_result[15], 
        legup_mult_unsigned_17_17_1_0_result[14], 
        legup_mult_unsigned_17_17_1_0_result[13], 
        legup_mult_unsigned_17_17_1_0_result[12], 
        legup_mult_unsigned_17_17_1_0_result[11], 
        legup_mult_unsigned_17_17_1_0_result[10], 
        legup_mult_unsigned_17_17_1_0_result[9], 
        legup_mult_unsigned_17_17_1_0_result[8], 
        legup_mult_unsigned_17_17_1_0_result[7], 
        legup_mult_unsigned_17_17_1_0_result[6], 
        legup_mult_unsigned_17_17_1_0_result[5], 
        legup_mult_unsigned_17_17_1_0_result[4], 
        legup_mult_unsigned_17_17_1_0_result[3], 
        legup_mult_unsigned_17_17_1_0_result[2], 
        legup_mult_unsigned_17_17_1_0_result[1], 
        legup_mult_unsigned_17_17_1_0_result[0]}), .b_read_data_a({
        b_read_data_a[16], b_read_data_a[15], b_read_data_a[14], 
        b_read_data_a[13], b_read_data_a[12], b_read_data_a[11], 
        b_read_data_a[10], b_read_data_a[9], b_read_data_a[8], 
        b_read_data_a[7], b_read_data_a[6], b_read_data_a[5], 
        b_read_data_a[4], b_read_data_a[3], b_read_data_a[2], 
        b_read_data_a[1], b_read_data_a[0]}), .a_read_data_a({
        a_read_data_a[16], a_read_data_a[15], a_read_data_a[14], 
        a_read_data_a[13], a_read_data_a[12], a_read_data_a[11], 
        a_read_data_a[10], a_read_data_a[9], a_read_data_a[8], 
        a_read_data_a[7], a_read_data_a[6], a_read_data_a[5], 
        a_read_data_a[4], a_read_data_a[3], a_read_data_a[2], 
        a_read_data_a[1], a_read_data_a[0]}), .reset_i(reset_i), 
        .N_232_i(N_232_i), .clk(clk));
    CFG2 #( .INIT(4'hE) )  
        un1_for_loop_alu_cpp_24_5_activate_pipeline_RNI97BRC (.A(
        for_loop_alu_cpp_24_5_inductionVar_stage0e), .B(reset), .Y(
        un1_for_loop_alu_cpp_24_5_activate_pipeline_RNI97BRC_Z));
    CFG2 #( .INIT(4'h8) )  \result_write_data_a_cZ[48]  (.A(
        legup_mult_unsigned_17_17_1_0_result[16]), .B(
        result_write_en_a), .Y(result_write_data_a[48]));
    CFG2 #( .INIT(4'h8) )  \result_address_a_cZ[3]  (.A(
        ALU_BB_2_addr18_reg_stage2_Z[6]), .B(result_write_en_a), .Y(
        result_address_a[3]));
    ARI1 #( .INIT(20'h555AA) )  ALU_BB_2_add17_0_0_cry_8 (.A(
        legup_mult_unsigned_15_17_1_2_result[8]), .B(
        legup_mult_unsigned_17_15_1_1_result[8]), .C(GND), .D(GND), 
        .FCI(ALU_BB_2_add17_0_0_cry_7_Z), .S(ALU_BB_2_add17_0_0_Z[8]), 
        .Y(ALU_BB_2_add17_0_0_cry_8_Y), .FCO(
        ALU_BB_2_add17_0_0_cry_8_Z));
    ARI1 #( .INIT(20'h555AA) )  ALU_BB_2_add_0_cry_14 (.A(
        a_read_data_a[14]), .B(b_read_data_a[14]), .C(GND), .D(GND), 
        .FCI(ALU_BB_2_add_0_cry_13_Z), .S(ALU_BB_2_add[14]), .Y(
        ALU_BB_2_add_0_cry_14_Y), .FCO(ALU_BB_2_add_0_cry_14_Z));
    CFG3 #( .INIT(8'h96) )  ALU_BB_2_add17_0_axb_0 (.A(
        ALU_BB_2_add17_0_0), .B(
        legup_mult_unsigned_17_15_1_1_result[0]), .C(
        legup_mult_unsigned_17_17_1_0_result[17]), .Y(
        ALU_BB_2_add17[17]));
    CFG2 #( .INIT(4'h8) )  \result_write_data_a_cZ[43]  (.A(
        legup_mult_unsigned_17_17_1_0_result[11]), .B(
        result_write_en_a), .Y(result_write_data_a[43]));
    CFG2 #( .INIT(4'h8) )  \result_write_data_a_cZ[6]  (.A(
        ALU_BB_2_add_reg_stage2_Z[6]), .B(result_write_en_a), .Y(
        result_write_data_a[6]));
    CFG3 #( .INIT(8'h0D) )  
        for_loop_alu_cpp_24_5_pipeline_finish_reg_3 (.A(
        for_loop_alu_cpp_24_5_pipeline_finishing_Z), .B(
        for_loop_alu_cpp_24_5_pipeline_finish_reg_Z), .C(
        un1_for_loop_alu_cpp_24_5_activate_pipeline_Z), .Y(
        for_loop_alu_cpp_24_5_pipeline_finish_reg_3_Z));
    ARI1 #( .INIT(20'h555AA) )  ALU_BB_2_add_0_cry_9 (.A(
        a_read_data_a[9]), .B(b_read_data_a[9]), .C(GND), .D(GND), 
        .FCI(ALU_BB_2_add_0_cry_8_Z), .S(ALU_BB_2_add[9]), .Y(
        ALU_BB_2_add_0_cry_9_Y), .FCO(ALU_BB_2_add_0_cry_9_Z));
    CFG2 #( .INIT(4'h8) )  \result_write_data_a_cZ[31]  (.A(
        ALU_BB_2_add_reg_stage2_Z[31]), .B(result_write_en_a), .Y(
        result_write_data_a[31]));
    SLE \ALU_BB_2_addr18_reg_stage1[7]  (.D(
        for_loop_alu_cpp_24_5_inductionVar_stage0_Z[4]), .CLK(clk), 
        .EN(a_read_en_a), .ALn(VCC), .ADn(VCC), .SLn(VCC), .SD(GND), 
        .LAT(GND), .Q(ALU_BB_2_addr18_reg_stage1_Z[7]));
    ARI1 #( .INIT(20'h555AA) )  ALU_BB_2_add_0_cry_15 (.A(
        a_read_data_a[15]), .B(b_read_data_a[15]), .C(GND), .D(GND), 
        .FCI(ALU_BB_2_add_0_cry_14_Z), .S(ALU_BB_2_add[15]), .Y(
        ALU_BB_2_add_0_cry_15_Y), .FCO(ALU_BB_2_add_0_cry_15_Z));
    CFG2 #( .INIT(4'h8) )  \result_write_data_a_cZ[36]  (.A(
        legup_mult_unsigned_17_17_1_0_result[4]), .B(result_write_en_a)
        , .Y(result_write_data_a[36]));
    SLE \ALU_BB_2_add_reg_stage2[1]  (.D(ALU_BB_2_add[1]), .CLK(clk), 
        .EN(for_loop_alu_cpp_24_5_valid_bit_1_Z), .ALn(VCC), .ADn(VCC), 
        .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        ALU_BB_2_add_reg_stage2_Z[1]));
    ARI1 #( .INIT(20'h555AA) )  ALU_BB_2_add17_0_0_cry_13 (.A(
        legup_mult_unsigned_15_17_1_2_result[13]), .B(
        legup_mult_unsigned_17_15_1_1_result[13]), .C(GND), .D(GND), 
        .FCI(ALU_BB_2_add17_0_0_cry_12_Z), .S(ALU_BB_2_add17_0_0_Z[13])
        , .Y(ALU_BB_2_add17_0_0_cry_13_Y), .FCO(
        ALU_BB_2_add17_0_0_cry_13_Z));
    CFG2 #( .INIT(4'h8) )  \result_write_data_a_cZ[27]  (.A(
        ALU_BB_2_add_reg_stage2_Z[27]), .B(result_write_en_a), .Y(
        result_write_data_a[27]));
    CFG2 #( .INIT(4'h8) )  \result_address_a_cZ[6]  (.A(
        ALU_BB_2_addr18_reg_stage2_Z[9]), .B(result_write_en_a), .Y(
        result_address_a[6]));
    ARI1 #( .INIT(20'h555AA) )  ALU_BB_2_add17_0_cry_9 (.A(
        ALU_BB_2_add17_0_0_Z[9]), .B(
        legup_mult_unsigned_17_17_1_0_result[26]), .C(GND), .D(GND), 
        .FCI(ALU_BB_2_add17_0_cry_8_Z), .S(ALU_BB_2_add17[26]), .Y(
        ALU_BB_2_add17_0_cry_9_Y), .FCO(ALU_BB_2_add17_0_cry_9_Z));
    ARI1 #( .INIT(20'h555AA) )  ALU_BB_2_add17_0_cry_11 (.A(
        ALU_BB_2_add17_0_0_Z[11]), .B(
        legup_mult_unsigned_17_17_1_0_result[28]), .C(GND), .D(GND), 
        .FCI(ALU_BB_2_add17_0_cry_10_Z), .S(ALU_BB_2_add17[28]), .Y(
        ALU_BB_2_add17_0_cry_11_Y), .FCO(ALU_BB_2_add17_0_cry_11_Z));
    SLE \ALU_BB_2_add_reg_stage2[3]  (.D(ALU_BB_2_add[3]), .CLK(clk), 
        .EN(for_loop_alu_cpp_24_5_valid_bit_1_Z), .ALn(VCC), .ADn(VCC), 
        .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        ALU_BB_2_add_reg_stage2_Z[3]));
    SLE \ALU_BB_2_add_reg_stage2[27]  (.D(ALU_BB_2_add[27]), .CLK(clk), 
        .EN(for_loop_alu_cpp_24_5_valid_bit_1_Z), .ALn(VCC), .ADn(VCC), 
        .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        ALU_BB_2_add_reg_stage2_Z[27]));
    SLE \for_loop_alu_cpp_24_5_num_active_iterations[2]  (.D(SUM[2]), 
        .CLK(clk), .EN(VCC), .ALn(VCC), .ADn(VCC), .SLn(reset_i), .SD(
        GND), .LAT(GND), .Q(
        for_loop_alu_cpp_24_5_num_active_iterations_Z[2]));
    SLE \ALU_BB_2_addr18_reg_stage1[9]  (.D(
        for_loop_alu_cpp_24_5_inductionVar_stage0_Z[6]), .CLK(clk), 
        .EN(a_read_en_a), .ALn(VCC), .ADn(VCC), .SLn(VCC), .SD(GND), 
        .LAT(GND), .Q(ALU_BB_2_addr18_reg_stage1_Z[9]));
    SLE \ALU_BB_2_add_reg_stage2[10]  (.D(ALU_BB_2_add[10]), .CLK(clk), 
        .EN(for_loop_alu_cpp_24_5_valid_bit_1_Z), .ALn(VCC), .ADn(VCC), 
        .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        ALU_BB_2_add_reg_stage2_Z[10]));
    SLE \for_loop_alu_cpp_24_5_inductionVar_stage0[4]  (.D(
        for_loop_alu_cpp_24_5_inductionVar_stage0_s[4]), .CLK(clk), 
        .EN(un1_for_loop_alu_cpp_24_5_activate_pipeline_RNI97BRC_Z), 
        .ALn(VCC), .ADn(VCC), .SLn(reset_i), .SD(GND), .LAT(GND), .Q(
        for_loop_alu_cpp_24_5_inductionVar_stage0_Z[4]));
    ARI1 #( .INIT(20'h555AA) )  ALU_BB_2_add_0_cry_5 (.A(
        a_read_data_a[5]), .B(b_read_data_a[5]), .C(GND), .D(GND), 
        .FCI(ALU_BB_2_add_0_cry_4_Z), .S(ALU_BB_2_add[5]), .Y(
        ALU_BB_2_add_0_cry_5_Y), .FCO(ALU_BB_2_add_0_cry_5_Z));
    CFG2 #( .INIT(4'h8) )  \b_address_a[0]  (.A(
        for_loop_alu_cpp_24_5_inductionVar_stage0_Z[0]), .B(
        a_read_en_a), .Y(a_address_a[0]));
    SLE \ALU_BB_2_addr18_reg_stage1[3]  (.D(
        for_loop_alu_cpp_24_5_inductionVar_stage0_Z[0]), .CLK(clk), 
        .EN(a_read_en_a), .ALn(VCC), .ADn(VCC), .SLn(VCC), .SD(GND), 
        .LAT(GND), .Q(ALU_BB_2_addr18_reg_stage1_Z[3]));
    CFG2 #( .INIT(4'h8) )  \result_address_a_cZ[5]  (.A(
        ALU_BB_2_addr18_reg_stage2_Z[8]), .B(result_write_en_a), .Y(
        result_address_a[5]));
    CFG4 #( .INIT(16'h9600) )  \result_write_data_a_cZ[49]  (.A(
        legup_mult_unsigned_17_17_1_0_result[17]), .B(
        legup_mult_unsigned_17_15_1_1_result[0]), .C(
        ALU_BB_2_add17_0_0), .D(result_write_en_a), .Y(
        result_write_data_a[49]));
    SLE \for_loop_alu_cpp_24_5_inductionVar_stage0[3]  (.D(
        for_loop_alu_cpp_24_5_inductionVar_stage0_s[3]), .CLK(clk), 
        .EN(un1_for_loop_alu_cpp_24_5_activate_pipeline_RNI97BRC_Z), 
        .ALn(VCC), .ADn(VCC), .SLn(reset_i), .SD(GND), .LAT(GND), .Q(
        for_loop_alu_cpp_24_5_inductionVar_stage0_Z[3]));
    CFG2 #( .INIT(4'h8) )  \result_address_a_cZ[1]  (.A(
        ALU_BB_2_addr18_reg_stage2_Z[4]), .B(result_write_en_a), .Y(
        result_address_a[1]));
    CFG2 #( .INIT(4'h8) )  \result_address_a_cZ[2]  (.A(
        ALU_BB_2_addr18_reg_stage2_Z[5]), .B(result_write_en_a), .Y(
        result_address_a[2]));
    CFG2 #( .INIT(4'h8) )  \result_write_data_a_cZ[3]  (.A(
        ALU_BB_2_add_reg_stage2_Z[3]), .B(result_write_en_a), .Y(
        result_write_data_a[3]));
    ARI1 #( .INIT(20'h555AA) )  ALU_BB_2_add17_0_0_cry_4 (.A(
        legup_mult_unsigned_15_17_1_2_result[4]), .B(
        legup_mult_unsigned_17_15_1_1_result[4]), .C(GND), .D(GND), 
        .FCI(ALU_BB_2_add17_0_0_cry_3_Z), .S(ALU_BB_2_add17_0_0_Z[4]), 
        .Y(ALU_BB_2_add17_0_0_cry_4_Y), .FCO(
        ALU_BB_2_add17_0_0_cry_4_Z));
    CFG2 #( .INIT(4'h8) )  \result_write_data_a_cZ[57]  (.A(
        ALU_BB_2_add17[25]), .B(result_write_en_a), .Y(
        result_write_data_a[57]));
    CFG2 #( .INIT(4'h8) )  \result_write_data_a_cZ[24]  (.A(
        ALU_BB_2_add_reg_stage2_Z[24]), .B(result_write_en_a), .Y(
        result_write_data_a[24]));
    CFG2 #( .INIT(4'h8) )  \result_write_data_a_cZ[17]  (.A(
        ALU_BB_2_add_reg_stage2_Z[17]), .B(result_write_en_a), .Y(
        result_write_data_a[17]));
    ARI1 #( .INIT(20'h48800) )  
        \for_loop_alu_cpp_24_5_inductionVar_stage0_cry[5]  (.A(VCC), 
        .B(for_loop_alu_cpp_24_5_inductionVar_stage0_Z[5]), .C(
        a_read_en_a), .D(GND), .FCI(
        for_loop_alu_cpp_24_5_inductionVar_stage0_cry_Z[4]), .S(
        for_loop_alu_cpp_24_5_inductionVar_stage0_s[5]), .Y(
        for_loop_alu_cpp_24_5_inductionVar_stage0_cry_Y[5]), .FCO(
        for_loop_alu_cpp_24_5_inductionVar_stage0_cry_Z[5]));
    CFG3 #( .INIT(8'hD0) )  \cur_state_srsts_0_a2[1]  (.A(
        for_loop_alu_cpp_24_5_pipeline_finishing_Z), .B(
        for_loop_alu_cpp_24_5_pipeline_finish_reg_Z), .C(a_clken), .Y(
        N_235));
    ARI1 #( .INIT(20'h555AA) )  ALU_BB_2_add17_0_cry_6 (.A(
        ALU_BB_2_add17_0_0_Z[6]), .B(
        legup_mult_unsigned_17_17_1_0_result[23]), .C(GND), .D(GND), 
        .FCI(ALU_BB_2_add17_0_cry_5_Z), .S(ALU_BB_2_add17[23]), .Y(
        ALU_BB_2_add17_0_cry_6_Y), .FCO(ALU_BB_2_add17_0_cry_6_Z));
    SLE \ALU_BB_2_add_reg_stage2[28]  (.D(ALU_BB_2_add[28]), .CLK(clk), 
        .EN(for_loop_alu_cpp_24_5_valid_bit_1_Z), .ALn(VCC), .ADn(VCC), 
        .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        ALU_BB_2_add_reg_stage2_Z[28]));
    CFG2 #( .INIT(4'h8) )  \result_write_data_a_cZ[28]  (.A(
        ALU_BB_2_add_reg_stage2_Z[28]), .B(result_write_en_a), .Y(
        result_write_data_a[28]));
    CFG2 #( .INIT(4'h8) )  \b_address_a[4]  (.A(
        for_loop_alu_cpp_24_5_inductionVar_stage0_Z[4]), .B(
        a_read_en_a), .Y(a_address_a[4]));
    SLE \ALU_BB_2_add_reg_stage2[25]  (.D(ALU_BB_2_add[25]), .CLK(clk), 
        .EN(for_loop_alu_cpp_24_5_valid_bit_1_Z), .ALn(VCC), .ADn(VCC), 
        .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        ALU_BB_2_add_reg_stage2_Z[25]));
    ARI1 #( .INIT(20'h555AA) )  ALU_BB_2_add17_0_0_cry_12 (.A(
        legup_mult_unsigned_15_17_1_2_result[12]), .B(
        legup_mult_unsigned_17_15_1_1_result[12]), .C(GND), .D(GND), 
        .FCI(ALU_BB_2_add17_0_0_cry_11_Z), .S(ALU_BB_2_add17_0_0_Z[12])
        , .Y(ALU_BB_2_add17_0_0_cry_12_Y), .FCO(
        ALU_BB_2_add17_0_0_cry_12_Z));
    CFG2 #( .INIT(4'h6) )  
        \un1_for_loop_alu_cpp_24_5_num_active_iterations_0_1.SUM[0]  (
        .A(un1_for_loop_alu_cpp_24_5_num_active_iterations6_Z[0]), .B(
        for_loop_alu_cpp_24_5_num_active_iterations_Z[0]), .Y(SUM[0]));
    CFG2 #( .INIT(4'h8) )  \result_write_data_a_cZ[23]  (.A(
        ALU_BB_2_add_reg_stage2_Z[23]), .B(result_write_en_a), .Y(
        result_write_data_a[23]));
    CFG4 #( .INIT(16'h0020) )  
        for_loop_alu_cpp_24_5_pipeline_finishing_2 (.A(
        for_loop_alu_cpp_24_5_valid_bit_3_Z), .B(
        for_loop_alu_cpp_24_5_num_active_iterations_Z[2]), .C(
        for_loop_alu_cpp_24_5_num_active_iterations_Z[0]), .D(
        for_loop_alu_cpp_24_5_num_active_iterations_Z[1]), .Y(
        for_loop_alu_cpp_24_5_pipeline_finishing_2_Z));
    SLE \ALU_BB_2_add_reg_stage2[6]  (.D(ALU_BB_2_add[6]), .CLK(clk), 
        .EN(for_loop_alu_cpp_24_5_valid_bit_1_Z), .ALn(VCC), .ADn(VCC), 
        .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        ALU_BB_2_add_reg_stage2_Z[6]));
    CFG2 #( .INIT(4'h8) )  \result_write_data_a_cZ[61]  (.A(
        ALU_BB_2_add17[29]), .B(result_write_en_a), .Y(
        result_write_data_a[61]));
    SLE \for_loop_alu_cpp_24_5_inductionVar_stage0[6]  (.D(
        for_loop_alu_cpp_24_5_inductionVar_stage0_s_Z[6]), .CLK(clk), 
        .EN(un1_for_loop_alu_cpp_24_5_activate_pipeline_RNI97BRC_Z), 
        .ALn(VCC), .ADn(VCC), .SLn(reset_i), .SD(GND), .LAT(GND), .Q(
        for_loop_alu_cpp_24_5_inductionVar_stage0_Z[6]));
    SLE \ALU_BB_2_add_reg_stage2[14]  (.D(ALU_BB_2_add[14]), .CLK(clk), 
        .EN(for_loop_alu_cpp_24_5_valid_bit_1_Z), .ALn(VCC), .ADn(VCC), 
        .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        ALU_BB_2_add_reg_stage2_Z[14]));
    CFG2 #( .INIT(4'h8) )  \result_write_data_a_cZ[54]  (.A(
        ALU_BB_2_add17[22]), .B(result_write_en_a), .Y(
        result_write_data_a[54]));
    CFG4 #( .INIT(16'h0054) )  \cur_state_nss_i_i[0]  (.A(reset), .B(
        start), .C(a_clken), .D(cur_state_Z[1]), .Y(
        cur_state_srsts_i_1[2]));
    CFG1 #( .INIT(2'h1) )  \cur_state_i_RNI7NAS[0]  (.A(
        cur_state_i_Z[0]), .Y(cur_state_i_i_0));
    ARI1 #( .INIT(20'h555AA) )  ALU_BB_2_add17_0_0_cry_5 (.A(
        legup_mult_unsigned_15_17_1_2_result[5]), .B(
        legup_mult_unsigned_17_15_1_1_result[5]), .C(GND), .D(GND), 
        .FCI(ALU_BB_2_add17_0_0_cry_4_Z), .S(ALU_BB_2_add17_0_0_Z[5]), 
        .Y(ALU_BB_2_add17_0_0_cry_5_Y), .FCO(
        ALU_BB_2_add17_0_0_cry_5_Z));
    CFG2 #( .INIT(4'h8) )  \result_write_data_a_cZ[14]  (.A(
        ALU_BB_2_add_reg_stage2_Z[14]), .B(result_write_en_a), .Y(
        result_write_data_a[14]));
    ARI1 #( .INIT(20'h555AA) )  ALU_BB_2_add_0_cry_22 (.A(
        a_read_data_a[22]), .B(b_read_data_a[22]), .C(GND), .D(GND), 
        .FCI(ALU_BB_2_add_0_cry_21_Z), .S(ALU_BB_2_add[22]), .Y(
        ALU_BB_2_add_0_cry_22_Y), .FCO(ALU_BB_2_add_0_cry_22_Z));
    SLE \ALU_BB_2_add_reg_stage2[11]  (.D(ALU_BB_2_add[11]), .CLK(clk), 
        .EN(for_loop_alu_cpp_24_5_valid_bit_1_Z), .ALn(VCC), .ADn(VCC), 
        .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        ALU_BB_2_add_reg_stage2_Z[11]));
    SLE \ALU_BB_2_addr18_reg_stage2[7]  (.D(
        ALU_BB_2_addr18_reg_stage1_Z[7]), .CLK(clk), .EN(
        for_loop_alu_cpp_24_5_valid_bit_1_Z), .ALn(VCC), .ADn(VCC), 
        .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        ALU_BB_2_addr18_reg_stage2_Z[7]));
    CFG2 #( .INIT(4'h8) )  \result_write_data_a_cZ[37]  (.A(
        legup_mult_unsigned_17_17_1_0_result[5]), .B(result_write_en_a)
        , .Y(result_write_data_a[37]));
    CFG2 #( .INIT(4'h8) )  \result_write_data_a_cZ[40]  (.A(
        legup_mult_unsigned_17_17_1_0_result[8]), .B(result_write_en_a)
        , .Y(result_write_data_a[40]));
    SLE \ALU_BB_2_add_reg_stage2[19]  (.D(ALU_BB_2_add[19]), .CLK(clk), 
        .EN(for_loop_alu_cpp_24_5_valid_bit_1_Z), .ALn(VCC), .ADn(VCC), 
        .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        ALU_BB_2_add_reg_stage2_Z[19]));
    SLE \ALU_BB_2_add_reg_stage2[13]  (.D(ALU_BB_2_add[13]), .CLK(clk), 
        .EN(for_loop_alu_cpp_24_5_valid_bit_1_Z), .ALn(VCC), .ADn(VCC), 
        .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        ALU_BB_2_add_reg_stage2_Z[13]));
    ARI1 #( .INIT(20'h48800) )  
        \for_loop_alu_cpp_24_5_inductionVar_stage0_cry[4]  (.A(VCC), 
        .B(for_loop_alu_cpp_24_5_inductionVar_stage0_Z[4]), .C(
        a_read_en_a), .D(GND), .FCI(
        for_loop_alu_cpp_24_5_inductionVar_stage0_cry_Z[3]), .S(
        for_loop_alu_cpp_24_5_inductionVar_stage0_s[4]), .Y(
        for_loop_alu_cpp_24_5_inductionVar_stage0_cry_Y[4]), .FCO(
        for_loop_alu_cpp_24_5_inductionVar_stage0_cry_Z[4]));
    CFG2 #( .INIT(4'h8) )  \result_write_data_a_cZ[58]  (.A(
        ALU_BB_2_add17[26]), .B(result_write_en_a), .Y(
        result_write_data_a[58]));
    CFG2 #( .INIT(4'h2) )  
        for_loop_alu_cpp_24_5_inductionVar_stage0_0_sqmuxa (.A(
        a_read_en_a), .B(reset), .Y(
        for_loop_alu_cpp_24_5_inductionVar_stage0_0_sqmuxa_Z));
    ARI1 #( .INIT(20'h555AA) )  ALU_BB_2_add_0_cry_30 (.A(
        a_read_data_a[30]), .B(b_read_data_a[30]), .C(GND), .D(GND), 
        .FCI(ALU_BB_2_add_0_cry_29_Z), .S(ALU_BB_2_add[30]), .Y(
        ALU_BB_2_add_0_cry_30_Y), .FCO(ALU_BB_2_add_0_cry_30_Z));
    CFG2 #( .INIT(4'h8) )  \result_write_data_a_cZ[53]  (.A(
        ALU_BB_2_add17[21]), .B(result_write_en_a), .Y(
        result_write_data_a[53]));
    CFG2 #( .INIT(4'h8) )  \result_write_data_a_cZ[29]  (.A(
        ALU_BB_2_add_reg_stage2_Z[29]), .B(result_write_en_a), .Y(
        result_write_data_a[29]));
    SLE \ALU_BB_2_addr18_reg_stage2[8]  (.D(
        ALU_BB_2_addr18_reg_stage1_Z[8]), .CLK(clk), .EN(
        for_loop_alu_cpp_24_5_valid_bit_1_Z), .ALn(VCC), .ADn(VCC), 
        .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        ALU_BB_2_addr18_reg_stage2_Z[8]));
    ARI1 #( .INIT(20'h555AA) )  ALU_BB_2_add_0_cry_23 (.A(
        a_read_data_a[23]), .B(b_read_data_a[23]), .C(GND), .D(GND), 
        .FCI(ALU_BB_2_add_0_cry_22_Z), .S(ALU_BB_2_add[23]), .Y(
        ALU_BB_2_add_0_cry_23_Y), .FCO(ALU_BB_2_add_0_cry_23_Z));
    CFG2 #( .INIT(4'h8) )  \result_write_data_a_cZ[18]  (.A(
        ALU_BB_2_add_reg_stage2_Z[18]), .B(result_write_en_a), .Y(
        result_write_data_a[18]));
    SLE for_loop_alu_cpp_24_5_valid_bit_0 (.D(
        for_loop_alu_cpp_24_5_start_Z), .CLK(clk), .EN(VCC), .ALn(VCC), 
        .ADn(VCC), .SLn(reset_i), .SD(GND), .LAT(GND), .Q(a_read_en_a));
    
endmodule


module ALU_top(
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
output ready;
output finish;
output a_clken;
output a_read_en_a;
output [6:0] a_address_a;
input  [31:0] a_read_data_a;
output a_read_en_b;
output [6:0] a_address_b;
input  [31:0] a_read_data_b;
output b_clken;
output b_read_en_a;
output [6:0] b_address_a;
input  [31:0] b_read_data_a;
output b_read_en_b;
output [6:0] b_address_b;
input  [31:0] b_read_data_b;
output result_clken;
output result_write_en_a;
output [63:0] result_write_data_a;
output result_read_en_a;
output [6:0] result_address_a;
input  [63:0] result_read_data_a;
output result_write_en_b;
output [63:0] result_write_data_b;
output result_read_en_b;
output [6:0] result_address_b;
input  [63:0] result_read_data_b;

    wire [6:0] a_address_a_net_1;
    wire a_read_en_a_net_1, a_clken_net_1, NN_1, GND, VCC;
    assign a_clken = a_clken_net_1;
    assign a_read_en_a = a_read_en_a_net_1;
    assign a_address_a[6] = a_address_a_net_1[6];
    assign a_address_a[5] = a_address_a_net_1[5];
    assign a_address_a[4] = a_address_a_net_1[4];
    assign a_address_a[3] = a_address_a_net_1[3];
    assign a_address_a[2] = a_address_a_net_1[2];
    assign a_address_a[1] = a_address_a_net_1[1];
    assign a_address_a[0] = a_address_a_net_1[0];
    assign a_read_en_b = GND;
    assign a_address_b[6] = GND;
    assign a_address_b[5] = GND;
    assign a_address_b[4] = GND;
    assign a_address_b[3] = GND;
    assign a_address_b[2] = GND;
    assign a_address_b[1] = GND;
    assign a_address_b[0] = GND;
    assign b_clken = a_clken_net_1;
    assign b_read_en_a = a_read_en_a_net_1;
    assign b_address_a[6] = a_address_a_net_1[6];
    assign b_address_a[5] = a_address_a_net_1[5];
    assign b_address_a[4] = a_address_a_net_1[4];
    assign b_address_a[3] = a_address_a_net_1[3];
    assign b_address_a[2] = a_address_a_net_1[2];
    assign b_address_a[1] = a_address_a_net_1[1];
    assign b_address_a[0] = a_address_a_net_1[0];
    assign b_read_en_b = GND;
    assign b_address_b[6] = GND;
    assign b_address_b[5] = GND;
    assign b_address_b[4] = GND;
    assign b_address_b[3] = GND;
    assign b_address_b[2] = GND;
    assign b_address_b[1] = GND;
    assign b_address_b[0] = GND;
    assign result_clken = a_clken_net_1;
    assign result_read_en_a = GND;
    assign result_write_en_b = GND;
    assign result_write_data_b[63] = GND;
    assign result_write_data_b[62] = GND;
    assign result_write_data_b[61] = GND;
    assign result_write_data_b[60] = GND;
    assign result_write_data_b[59] = GND;
    assign result_write_data_b[58] = GND;
    assign result_write_data_b[57] = GND;
    assign result_write_data_b[56] = GND;
    assign result_write_data_b[55] = GND;
    assign result_write_data_b[54] = GND;
    assign result_write_data_b[53] = GND;
    assign result_write_data_b[52] = GND;
    assign result_write_data_b[51] = GND;
    assign result_write_data_b[50] = GND;
    assign result_write_data_b[49] = GND;
    assign result_write_data_b[48] = GND;
    assign result_write_data_b[47] = GND;
    assign result_write_data_b[46] = GND;
    assign result_write_data_b[45] = GND;
    assign result_write_data_b[44] = GND;
    assign result_write_data_b[43] = GND;
    assign result_write_data_b[42] = GND;
    assign result_write_data_b[41] = GND;
    assign result_write_data_b[40] = GND;
    assign result_write_data_b[39] = GND;
    assign result_write_data_b[38] = GND;
    assign result_write_data_b[37] = GND;
    assign result_write_data_b[36] = GND;
    assign result_write_data_b[35] = GND;
    assign result_write_data_b[34] = GND;
    assign result_write_data_b[33] = GND;
    assign result_write_data_b[32] = GND;
    assign result_write_data_b[31] = GND;
    assign result_write_data_b[30] = GND;
    assign result_write_data_b[29] = GND;
    assign result_write_data_b[28] = GND;
    assign result_write_data_b[27] = GND;
    assign result_write_data_b[26] = GND;
    assign result_write_data_b[25] = GND;
    assign result_write_data_b[24] = GND;
    assign result_write_data_b[23] = GND;
    assign result_write_data_b[22] = GND;
    assign result_write_data_b[21] = GND;
    assign result_write_data_b[20] = GND;
    assign result_write_data_b[19] = GND;
    assign result_write_data_b[18] = GND;
    assign result_write_data_b[17] = GND;
    assign result_write_data_b[16] = GND;
    assign result_write_data_b[15] = GND;
    assign result_write_data_b[14] = GND;
    assign result_write_data_b[13] = GND;
    assign result_write_data_b[12] = GND;
    assign result_write_data_b[11] = GND;
    assign result_write_data_b[10] = GND;
    assign result_write_data_b[9] = GND;
    assign result_write_data_b[8] = GND;
    assign result_write_data_b[7] = GND;
    assign result_write_data_b[6] = GND;
    assign result_write_data_b[5] = GND;
    assign result_write_data_b[4] = GND;
    assign result_write_data_b[3] = GND;
    assign result_write_data_b[2] = GND;
    assign result_write_data_b[1] = GND;
    assign result_write_data_b[0] = GND;
    assign result_read_en_b = GND;
    assign result_address_b[6] = GND;
    assign result_address_b[5] = GND;
    assign result_address_b[4] = GND;
    assign result_address_b[3] = GND;
    assign result_address_b[2] = GND;
    assign result_address_b[1] = GND;
    assign result_address_b[0] = GND;
    
    VCC VCC_Z (.Y(VCC));
    CLKINT I_1 (.A(clk), .Y(NN_1));
    ALU_ALU ALU_inst (.result_write_data_a({result_write_data_a[63], 
        result_write_data_a[62], result_write_data_a[61], 
        result_write_data_a[60], result_write_data_a[59], 
        result_write_data_a[58], result_write_data_a[57], 
        result_write_data_a[56], result_write_data_a[55], 
        result_write_data_a[54], result_write_data_a[53], 
        result_write_data_a[52], result_write_data_a[51], 
        result_write_data_a[50], result_write_data_a[49], 
        result_write_data_a[48], result_write_data_a[47], 
        result_write_data_a[46], result_write_data_a[45], 
        result_write_data_a[44], result_write_data_a[43], 
        result_write_data_a[42], result_write_data_a[41], 
        result_write_data_a[40], result_write_data_a[39], 
        result_write_data_a[38], result_write_data_a[37], 
        result_write_data_a[36], result_write_data_a[35], 
        result_write_data_a[34], result_write_data_a[33], 
        result_write_data_a[32], result_write_data_a[31], 
        result_write_data_a[30], result_write_data_a[29], 
        result_write_data_a[28], result_write_data_a[27], 
        result_write_data_a[26], result_write_data_a[25], 
        result_write_data_a[24], result_write_data_a[23], 
        result_write_data_a[22], result_write_data_a[21], 
        result_write_data_a[20], result_write_data_a[19], 
        result_write_data_a[18], result_write_data_a[17], 
        result_write_data_a[16], result_write_data_a[15], 
        result_write_data_a[14], result_write_data_a[13], 
        result_write_data_a[12], result_write_data_a[11], 
        result_write_data_a[10], result_write_data_a[9], 
        result_write_data_a[8], result_write_data_a[7], 
        result_write_data_a[6], result_write_data_a[5], 
        result_write_data_a[4], result_write_data_a[3], 
        result_write_data_a[2], result_write_data_a[1], 
        result_write_data_a[0]}), .result_address_a({
        result_address_a[6], result_address_a[5], result_address_a[4], 
        result_address_a[3], result_address_a[2], result_address_a[1], 
        result_address_a[0]}), .a_address_a({a_address_a_net_1[6], 
        a_address_a_net_1[5], a_address_a_net_1[4], 
        a_address_a_net_1[3], a_address_a_net_1[2], 
        a_address_a_net_1[1], a_address_a_net_1[0]}), .a_read_data_a({
        a_read_data_a[31], a_read_data_a[30], a_read_data_a[29], 
        a_read_data_a[28], a_read_data_a[27], a_read_data_a[26], 
        a_read_data_a[25], a_read_data_a[24], a_read_data_a[23], 
        a_read_data_a[22], a_read_data_a[21], a_read_data_a[20], 
        a_read_data_a[19], a_read_data_a[18], a_read_data_a[17], 
        a_read_data_a[16], a_read_data_a[15], a_read_data_a[14], 
        a_read_data_a[13], a_read_data_a[12], a_read_data_a[11], 
        a_read_data_a[10], a_read_data_a[9], a_read_data_a[8], 
        a_read_data_a[7], a_read_data_a[6], a_read_data_a[5], 
        a_read_data_a[4], a_read_data_a[3], a_read_data_a[2], 
        a_read_data_a[1], a_read_data_a[0]}), .b_read_data_a({
        b_read_data_a[31], b_read_data_a[30], b_read_data_a[29], 
        b_read_data_a[28], b_read_data_a[27], b_read_data_a[26], 
        b_read_data_a[25], b_read_data_a[24], b_read_data_a[23], 
        b_read_data_a[22], b_read_data_a[21], b_read_data_a[20], 
        b_read_data_a[19], b_read_data_a[18], b_read_data_a[17], 
        b_read_data_a[16], b_read_data_a[15], b_read_data_a[14], 
        b_read_data_a[13], b_read_data_a[12], b_read_data_a[11], 
        b_read_data_a[10], b_read_data_a[9], b_read_data_a[8], 
        b_read_data_a[7], b_read_data_a[6], b_read_data_a[5], 
        b_read_data_a[4], b_read_data_a[3], b_read_data_a[2], 
        b_read_data_a[1], b_read_data_a[0]}), .cur_state_i_i_0(ready), 
        .start(start), .finish_1z(finish), .a_clken(a_clken_net_1), 
        .result_write_en_a(result_write_en_a), .a_read_en_a(
        a_read_en_a_net_1), .clk(NN_1), .reset(reset));
    GND GND_Z (.Y(GND));
    
endmodule
