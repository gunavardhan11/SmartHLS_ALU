`timescale 1 ns / 10 ps
module ALU_top_tb ();
localparam NUM_CALLS = 1;
localparam AXI_VERBOSE_LEVEL = 0;

localparam INPUT_FIFO_STALL_PROB = 0;
localparam OUTPUT_FIFO_STALL_PROB = 0;
localparam MAX_STALL_CYCLES = 5;

localparam a_IN_SW_DAT = "sw/ALU_a.in.sw.dat";
localparam a_OUT_HW_DAT = "sw/ALU_a.out.hw.dat";
localparam b_IN_SW_DAT = "sw/ALU_b.in.sw.dat";
localparam b_OUT_HW_DAT = "sw/ALU_b.out.hw.dat";
localparam result_IN_SW_DAT = "sw/ALU_result.in.sw.dat";
localparam result_OUT_HW_DAT = "sw/ALU_result.out.hw.dat";


integer output_ports_finished = 0;
//integer mismatches = 0;

reg clk;
initial clk = 0;
always @(clk) clk <= #5 ~clk;

wire finish;
reg ready;
reg DUT_ready;

// start.
reg start;
// reset.
reg reset;
reg ready_TO_DUT_DS;
wire all_init;
initial begin : start_block
    integer i;
    integer calls;
    ready_TO_DUT_DS = 0;
    start = 0;
    calls = 0;
    reset = 1;
    repeat (10) @(negedge clk);
    reset = 0;
    @(posedge clk)
    while(calls < NUM_CALLS) begin
        wait(all_init == 0)
        start = 1;
    	 ready_TO_DUT_DS = 1;
        @(posedge clk) #1;
        start = 0;
        wait (finish == 1)
    	 ready_TO_DUT_DS = 0;
        @(posedge clk)
        calls = calls + 1;
    end
end

reg accel_start;
reg accel_ready;
reg accel_finish;
assign accel_start = start;
assign accel_ready = ready;
assign accel_finish = finish;


integer cycle_count = 0;
always @ (posedge clk) begin
    if (reset)
        cycle_count <= 0;
    else if (!all_init)
        cycle_count <= cycle_count + 1;
end

wire a_clken;
wire [7 - 1:0] a_address_a;
wire [7 - 1:0] a_address_b;
wire a_write_en_a;
wire a_write_en_b;
wire a_read_en_a;
wire a_read_en_b;
wire [32 - 1:0] a_write_data_a;
wire [32 - 1:0] a_write_data_b;
wire [32 - 1:0] a_read_data_a;
wire [32 - 1:0] a_read_data_b;
wire [4 - 1:0] a_byte_en_a;
wire [4 - 1:0] a_byte_en_b;
wire b_clken;
wire [7 - 1:0] b_address_a;
wire [7 - 1:0] b_address_b;
wire b_write_en_a;
wire b_write_en_b;
wire b_read_en_a;
wire b_read_en_b;
wire [32 - 1:0] b_write_data_a;
wire [32 - 1:0] b_write_data_b;
wire [32 - 1:0] b_read_data_a;
wire [32 - 1:0] b_read_data_b;
wire [4 - 1:0] b_byte_en_a;
wire [4 - 1:0] b_byte_en_b;
wire result_clken;
wire [7 - 1:0] result_address_a;
wire [7 - 1:0] result_address_b;
wire result_write_en_a;
wire result_write_en_b;
wire result_read_en_a;
wire result_read_en_b;
wire [64 - 1:0] result_write_data_a;
wire [64 - 1:0] result_write_data_b;
wire [64 - 1:0] result_read_data_a;
wire [64 - 1:0] result_read_data_b;
wire [8 - 1:0] result_byte_en_a;
wire [8 - 1:0] result_byte_en_b;








ALU_top DUT_ALU_top (
   .clk( clk ),
   .reset( reset ),
   .start( start ),
   .ready( DUT_ready ),
   .finish( finish ),
   // memory argument: a
   .a_clken( a_clken ),
   .a_address_a( a_address_a ),
   .a_address_b( a_address_b ),
   .a_read_en_a( a_read_en_a ),
   .a_read_en_b( a_read_en_b ),
   .a_read_data_a( a_read_data_a ),
   .a_read_data_b( a_read_data_b ),
   // memory argument: b
   .b_clken( b_clken ),
   .b_address_a( b_address_a ),
   .b_address_b( b_address_b ),
   .b_read_en_a( b_read_en_a ),
   .b_read_en_b( b_read_en_b ),
   .b_read_data_a( b_read_data_a ),
   .b_read_data_b( b_read_data_b ),
   // memory argument: result
   .result_clken( result_clken ),
   .result_address_a( result_address_a ),
   .result_address_b( result_address_b ),
   .result_read_en_a( result_read_en_a ),
   .result_read_en_b( result_read_en_b ),
   .result_read_data_a( result_read_data_a ),
   .result_read_data_b( result_read_data_b ),
   .result_write_en_a( result_write_en_a ),
   .result_write_en_b( result_write_en_b ),
   .result_write_data_a( result_write_data_a ),
   .result_write_data_b( result_write_data_b )

);










cosim_ram_dual_port a (
	.clk( clk ),
	.clken( a_clken ),
	.address_a( a_address_a ),
	.write_en_a( a_write_en_a ),
	.write_data_a( a_write_data_a ),
	.byte_en_a( a_byte_en_a ),
	.read_data_a( a_read_data_a ),
	.address_b( a_address_b ),
	.write_en_b( a_write_en_b ),
	.write_data_b( a_write_data_b ),
	.byte_en_b( a_byte_en_b ),
	.read_data_b( a_read_data_b )
);
defparam a.width_a = 32;
defparam a.widthad_a = 7;
defparam a.width_be_a = 4;
defparam a.numwords_a = 100;
defparam a.width_b = 32;
defparam a.widthad_b = 7;
defparam a.width_be_b = 4;
defparam a.numwords_b = 100;
defparam a.latency = 1;
defparam a.uses_byte_enables = 0;


// reg a_store_process_done;

initial begin : initialize_memory_a
    integer fp;
    integer calls;
    string filename;
    calls = 0;
    @(posedge clk);
    wait(reset == 0);
    while(calls < NUM_CALLS) begin
        wait (accel_start == 1 && accel_ready == 1);
        // wait (a_store_process_done == 1);
        // a_store_process_done = 0;
        if (calls < 100)
            $display("Initializing memory a at cycle = %d", cycle_count);
        $sformat(filename, {a_IN_SW_DAT,"%0d"}, calls);
        fp = $fopen(filename, "r");
        if(fp == 0) begin
            $display("Error: Could not open file '%s'", filename);
            $finish;
        end
        $readmemh(filename, a.regular.ram_dual_port_regular_inst.ram.ram);
        $fclose(fp);
        @(posedge clk); #1;
        calls = calls + 1;
    end
end

initial begin : store_memory_a
    integer fp;
    integer calls;
    string filename;
    calls = 0;
    @(posedge clk);
    wait(reset == 0);
    // a_store_process_done = 1;
    while(calls < NUM_CALLS) begin
        wait (accel_finish == 1);
        if (calls < 100)
            $display("Storing memory contents a at cycle = %d", cycle_count);
        $sformat(filename, {a_OUT_HW_DAT,"%0d"}, calls);
        $writememh(filename, a.regular.ram_dual_port_regular_inst.ram.ram);
        // a_store_process_done = 1;
        calls = calls + 1;
        @(posedge clk); #1; 
    end
end



cosim_ram_dual_port b (
	.clk( clk ),
	.clken( b_clken ),
	.address_a( b_address_a ),
	.write_en_a( b_write_en_a ),
	.write_data_a( b_write_data_a ),
	.byte_en_a( b_byte_en_a ),
	.read_data_a( b_read_data_a ),
	.address_b( b_address_b ),
	.write_en_b( b_write_en_b ),
	.write_data_b( b_write_data_b ),
	.byte_en_b( b_byte_en_b ),
	.read_data_b( b_read_data_b )
);
defparam b.width_a = 32;
defparam b.widthad_a = 7;
defparam b.width_be_a = 4;
defparam b.numwords_a = 100;
defparam b.width_b = 32;
defparam b.widthad_b = 7;
defparam b.width_be_b = 4;
defparam b.numwords_b = 100;
defparam b.latency = 1;
defparam b.uses_byte_enables = 0;


// reg b_store_process_done;

initial begin : initialize_memory_b
    integer fp;
    integer calls;
    string filename;
    calls = 0;
    @(posedge clk);
    wait(reset == 0);
    while(calls < NUM_CALLS) begin
        wait (accel_start == 1 && accel_ready == 1);
        // wait (b_store_process_done == 1);
        // b_store_process_done = 0;
        if (calls < 100)
            $display("Initializing memory b at cycle = %d", cycle_count);
        $sformat(filename, {b_IN_SW_DAT,"%0d"}, calls);
        fp = $fopen(filename, "r");
        if(fp == 0) begin
            $display("Error: Could not open file '%s'", filename);
            $finish;
        end
        $readmemh(filename, b.regular.ram_dual_port_regular_inst.ram.ram);
        $fclose(fp);
        @(posedge clk); #1;
        calls = calls + 1;
    end
end

initial begin : store_memory_b
    integer fp;
    integer calls;
    string filename;
    calls = 0;
    @(posedge clk);
    wait(reset == 0);
    // b_store_process_done = 1;
    while(calls < NUM_CALLS) begin
        wait (accel_finish == 1);
        if (calls < 100)
            $display("Storing memory contents b at cycle = %d", cycle_count);
        $sformat(filename, {b_OUT_HW_DAT,"%0d"}, calls);
        $writememh(filename, b.regular.ram_dual_port_regular_inst.ram.ram);
        // b_store_process_done = 1;
        calls = calls + 1;
        @(posedge clk); #1; 
    end
end



cosim_ram_dual_port result (
	.clk( clk ),
	.clken( result_clken ),
	.address_a( result_address_a ),
	.write_en_a( result_write_en_a ),
	.write_data_a( result_write_data_a ),
	.byte_en_a( result_byte_en_a ),
	.read_data_a( result_read_data_a ),
	.address_b( result_address_b ),
	.write_en_b( result_write_en_b ),
	.write_data_b( result_write_data_b ),
	.byte_en_b( result_byte_en_b ),
	.read_data_b( result_read_data_b )
);
defparam result.width_a = 64;
defparam result.widthad_a = 7;
defparam result.width_be_a = 8;
defparam result.numwords_a = 100;
defparam result.width_b = 64;
defparam result.widthad_b = 7;
defparam result.width_be_b = 8;
defparam result.numwords_b = 100;
defparam result.latency = 1;
defparam result.uses_byte_enables = 0;


// reg result_store_process_done;

initial begin : initialize_memory_result
    integer fp;
    integer calls;
    string filename;
    calls = 0;
    @(posedge clk);
    wait(reset == 0);
    while(calls < NUM_CALLS) begin
        wait (accel_start == 1 && accel_ready == 1);
        // wait (result_store_process_done == 1);
        // result_store_process_done = 0;
        if (calls < 100)
            $display("Initializing memory result at cycle = %d", cycle_count);
        $sformat(filename, {result_IN_SW_DAT,"%0d"}, calls);
        fp = $fopen(filename, "r");
        if(fp == 0) begin
            $display("Error: Could not open file '%s'", filename);
            $finish;
        end
        $readmemh(filename, result.regular.ram_dual_port_regular_inst.ram.ram);
        $fclose(fp);
        @(posedge clk); #1;
        calls = calls + 1;
    end
end

initial begin : store_memory_result
    integer fp;
    integer calls;
    string filename;
    calls = 0;
    @(posedge clk);
    wait(reset == 0);
    // result_store_process_done = 1;
    while(calls < NUM_CALLS) begin
        wait (accel_finish == 1);
        if (calls < 100)
            $display("Storing memory contents result at cycle = %d", cycle_count);
        $sformat(filename, {result_OUT_HW_DAT,"%0d"}, calls);
        $writememh(filename, result.regular.ram_dual_port_regular_inst.ram.ram);
        // result_store_process_done = 1;
        calls = calls + 1;
        @(posedge clk); #1; 
    end
end



assign all_init = 0;

assign ready = DUT_ready & !all_init;
assign all_done = 1;

reg finished;

// Begin reporting
integer start_cycles[$] = {};
integer num_calls_started = 0;
integer max_II = 0;
integer min_II = 2147483647;
integer max_call_latency = 0;
integer min_call_latency = 2147483647;
longint total_II = 0;
longint total_call_latency = 0;
initial begin : report_start_ALU_top
    integer calls;
    integer II;
    integer prev_start;
    calls = 0;
    prev_start = 0;
    @(posedge clk);
    wait(reset == 0);
    while(calls < NUM_CALLS) begin
        wait (accel_start == 1 && accel_ready == 1);
        if (calls < 100)
            $display("--- ALU_top Call %d: start at cycle = %d", calls, cycle_count);
        if (calls > 0) begin
            II = cycle_count - prev_start;
            total_II += II;
            if (max_II < II)
                max_II = II;
            if (min_II > II)
                min_II = II;
        end
        prev_start = cycle_count;
        start_cycles.push_back(cycle_count);
        @(posedge clk); #1;
        calls = calls + 1;
        num_calls_started = num_calls_started + 1;
    end
end
initial begin : report_finish_ALU_top
    integer calls;
    integer start_for_this_call;
    integer call_latency;
    calls = 0;
    @(posedge clk);
    wait(reset == 0);
    while(calls < NUM_CALLS) begin
        wait (accel_finish == 1);
        start_for_this_call = start_cycles.pop_front();
        call_latency = cycle_count - start_for_this_call;
        total_call_latency += call_latency;
        if (max_call_latency < call_latency)
            max_call_latency = call_latency;
        if (min_call_latency > call_latency)
            min_call_latency = call_latency;
        if (calls < 100)
            $display("--- ALU_top Call %d: finish at cycle = %d, total latency = ", calls, cycle_count, call_latency);
        calls = calls + 1;
        @(posedge clk); #1;
    end
end
// End reporting

initial begin : finish_condition
    integer finish_count;
    finished = 0;
    finish_count = 0;
    while (finish_count < NUM_CALLS) begin
        if (finish) begin
            finish_count = finish_count + 1;
            if ((finish_count < 100) || (finish_count >= 100 && finish_count % 100 == 0))
                $display("%d / %d function calls completed.", finish_count, NUM_CALLS);
            if (finish_count == 100)
                $display("\n### Suppressing repeated log messages after 100-th calls. ###\n\n");
        end
        wait(all_init == 0);
        @(posedge clk);
    end
    while (!all_done) begin
        @(posedge clk);
    end
    if (NUM_CALLS > 1) begin
        $display("");
        $display("ALU_top final call statistics summary:");
        // Note: Usually, num_calls_started should == NUM_CALLS, but might not
        // match for function pipelines with II > 1 that are free-running. In
        // these cases, the call latencies are not reliable, so 0 is printed.
        if (num_calls_started == NUM_CALLS) begin
            $display("- Latency:  Max = %d, Min = %d, Avg = %7.2f", max_call_latency, min_call_latency, $itor(total_call_latency) / $itor(NUM_CALLS));
        end else begin
            $display("- Latency:  Max = %d, Min = %d, Avg = %7.2f", 0, 0, $itor(0));
        end
        $display("- II:       Max = %d, Min = %d, Avg = %7.2f", max_II, min_II, $itor(total_II) / $itor(num_calls_started-1));
        $display("");
    end else begin
        $display("ALU_top execution time (cycles): %d", max_call_latency);
    end
    $display("Number of calls: %d", num_calls_started);
    $display("ALU_top simulation time (cycles): %d", cycle_count);
    //if (mismatches != 0) begin
        //$display("Error: %d mismatches between SW and HW simulation", mismatches);
        //$display("SW/HW co-simulation result: FAIL");
    //end
    finished = 1;
end

// Terminate simulation with error message if 'finish' becomes undefined, usually due to FSM
// got stuck in undefined state
initial begin : monitor_finish
    @(negedge reset);
    wait( finish === 1'bx );
    $display( "Error: Undefined 'finish' detected!" );
    repeat(3) @(posedge clk);
    $finish;
end

endmodule
module cosim_tb();
initial $display("Running SW/HW co-simulation...");
reg clk;
initial clk = 0;
always @(clk) clk <= #5 ~clk;
ALU_top_tb ALU_top_tb_inst();
initial begin : finish_condition
	while (!(ALU_top_tb_inst.finished)) begin
		@(posedge clk);
	end
	$finish;
end
endmodule

`timescale 1ns / 1ns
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

module cosim_ram_dual_port (
	clk,
	clken,
	address_a,
	read_en_a,
	write_en_a,
	write_data_a,
	byte_en_a,
	read_data_a,
	address_b,
	read_en_b,
	write_en_b,
	write_data_b,
	byte_en_b,
	read_data_b
);

parameter  width_a = 1'd1;
parameter  widthad_a = 1'd1;
parameter  numwords_a = 1'd1;
parameter  width_be_a = 1'd1;
parameter  width_b = 1'd1;
parameter  widthad_b = 1'd1;
parameter  numwords_b = 1'd1;
parameter  width_be_b = 1'd1;
parameter  init_file = "";
parameter  latency = 1;
parameter  fpga_device = "";
parameter  uses_byte_enables = 1'd0;
parameter  coalesce_same_word_writes = 1'd0;  // for byte-enable access
parameter  synthesis_ram_style = "";

input  clk;
input  clken;
input [(widthad_a-1):0] address_a;
output wire [(width_a-1):0] read_data_a;
wire [(width_a-1):0] read_data_a_wire;
input  read_en_a;
input  write_en_a;
input [(width_a-1):0] write_data_a;
input [width_be_a-1:0] byte_en_a;
input [(widthad_b-1):0] address_b;
output wire [(width_b-1):0] read_data_b;
wire [(width_b-1):0] read_data_b_wire;
input  read_en_b;
input  write_en_b;
input [(width_b-1):0] write_data_b;
input [width_be_b-1:0] byte_en_b;

localparam input_latency = ((latency - 1) >> 1);
localparam output_latency = (latency - 1) - input_latency;
localparam output_latency_inner_module = ((output_latency >= 1) ? 1 : 0);
localparam output_latency_wrapper = output_latency - output_latency_inner_module;
integer latency_num;

// additional input registers if needed
reg [(widthad_a-1):0] address_a_reg[input_latency:0];
reg  write_en_a_reg[input_latency:0];
reg [(width_a-1):0] write_data_a_reg[input_latency:0];
reg [(width_be_a-1):0] byte_en_a_reg[input_latency:0];
reg [(widthad_b-1):0] address_b_reg[input_latency:0];
reg  write_en_b_reg[input_latency:0];
reg [(width_b-1):0] write_data_b_reg[input_latency:0];
reg [(width_be_b-1):0] byte_en_b_reg[input_latency:0];

always @(*) begin
    address_a_reg[0] = address_a;
    write_en_a_reg[0] = write_en_a;
    write_data_a_reg[0] = write_data_a;
    byte_en_a_reg[0] = byte_en_a;
    address_b_reg[0] = address_b;
    write_en_b_reg[0] = write_en_b;
    write_data_b_reg[0] = write_data_b;
    byte_en_b_reg[0] = byte_en_b;
end

always @(posedge clk)
if (clken) begin
    for (latency_num = 0; latency_num < input_latency; latency_num = latency_num + 1) begin
        address_a_reg[latency_num + 1] <= address_a_reg[latency_num];
        write_en_a_reg[latency_num + 1] <= write_en_a_reg[latency_num];
        write_data_a_reg[latency_num + 1] <= write_data_a_reg[latency_num];
        byte_en_a_reg[latency_num + 1] <= byte_en_a_reg[latency_num];
        address_b_reg[latency_num + 1] <= address_b_reg[latency_num];
        write_en_b_reg[latency_num + 1] <= write_en_b_reg[latency_num];
        write_data_b_reg[latency_num + 1] <= write_data_b_reg[latency_num];
        byte_en_b_reg[latency_num + 1] <= byte_en_b_reg[latency_num];
    end
end

generate
if (uses_byte_enables == 1) begin : byte_enabled

    wire [(width_a-1):0]    byte_enabled_write_data_a;
    wire [width_be_a-1:0]   byte_enabled_byte_en_a;

    wire                    byte_enabled_write_en_b;

    if (coalesce_same_word_writes == 1) begin : enable_coalescing

        //-------------------------------------------------------
        // When both ports are writing to the same word in memory,
        // both writes will be dynamically coalesced/combined
        // together and issued through port A. Implementation
        // is based on the assumption that no same byte in the
        // word will be attempted to be written by both ports.
        //
        // Depends on the implementation decision taken by the
        // synthesis tools, issue writes to the same word
        // (but different bytes) in both ports could be illegal.
        //-------------------------------------------------------

        wire                    coalesce;

        assign coalesce = ( write_en_a_reg[input_latency] & write_en_b_reg[input_latency] ) &&
                          ( address_a_reg[input_latency] == address_b_reg[input_latency] );

        genvar bank;
        for( bank=0; bank < width_be_a; bank = bank + 1 ) begin
            assign byte_enabled_write_data_a[bank*8 +: 8] = ( coalesce & byte_en_b_reg[input_latency][bank] )?
                                                            write_data_b_reg[input_latency][bank*8 +: 8] :
                                                            write_data_a_reg[input_latency][bank*8 +: 8];
        end

        assign byte_enabled_byte_en_a    = ( {width_be_a{coalesce}} & byte_en_b_reg[input_latency] ) | byte_en_a_reg[input_latency];

        assign byte_enabled_write_en_b   = ~coalesce & write_en_b_reg[input_latency];

    end else begin : no_coalescing

        assign byte_enabled_write_data_a = write_data_a_reg[input_latency];
        assign byte_enabled_byte_en_a    = byte_en_a_reg[input_latency];

        assign byte_enabled_write_en_b   = write_en_b_reg[input_latency];

    end

    // instantiate byte-enabled RAM
    cosim_ram_dual_port_byte_enabled ram_dual_port_byte_enabled_inst(
        .clk         ( clk                             ),
        .clken       ( clken                           ),
        .address_a   ( address_a_reg[input_latency]    ),
        .read_en_a   (                                 ),
        .write_en_a  ( write_en_a_reg[input_latency]   ),
        .write_data_a( byte_enabled_write_data_a       ),
        .byte_en_a   ( byte_enabled_byte_en_a          ),
        .read_data_a ( read_data_a_wire                ),
        .address_b   ( address_b_reg[input_latency]    ),
        .read_en_b   (                                 ),
        .write_en_b  ( byte_enabled_write_en_b         ),
        .write_data_b( write_data_b_reg[input_latency] ),
        .byte_en_b   ( byte_en_b_reg[input_latency]    ),
        .read_data_b ( read_data_b_wire                )
    );
    defparam
        ram_dual_port_byte_enabled_inst.width_a             = width_a,
        ram_dual_port_byte_enabled_inst.width_be_a          = width_be_a,
        ram_dual_port_byte_enabled_inst.widthad_a           = widthad_a,
        ram_dual_port_byte_enabled_inst.numwords_a          = numwords_a,
        ram_dual_port_byte_enabled_inst.width_b             = width_b,
        ram_dual_port_byte_enabled_inst.width_be_b          = width_be_b,
        ram_dual_port_byte_enabled_inst.widthad_b           = widthad_b,
        ram_dual_port_byte_enabled_inst.numwords_b          = numwords_b,
        ram_dual_port_byte_enabled_inst.use_output_reg      = output_latency_inner_module,
        ram_dual_port_byte_enabled_inst.fpga_device         = fpga_device,
        ram_dual_port_byte_enabled_inst.synthesis_ram_style = synthesis_ram_style,
        ram_dual_port_byte_enabled_inst.init_file           = init_file;

end else begin : regular

    // instantiate non-byte-enabled RAM
    cosim_ram_dual_port_regular ram_dual_port_regular_inst(
        .clk(clk),
        .clken(clken),
        .address_a(address_a_reg[input_latency]),
        .read_en_a(),
        .write_en_a(write_en_a_reg[input_latency]),
        .write_data_a(write_data_a_reg[input_latency]),        
        .read_data_a(read_data_a_wire),
        .address_b(address_b_reg[input_latency]),
        .read_en_b(),
        .write_en_b(write_en_b_reg[input_latency]),
        .write_data_b(write_data_b_reg[input_latency]),        
        .read_data_b(read_data_b_wire)
    );
    defparam
        ram_dual_port_regular_inst.width_a = width_a,        
        ram_dual_port_regular_inst.widthad_a = widthad_a,
        ram_dual_port_regular_inst.numwords_a = numwords_a,
        ram_dual_port_regular_inst.width_b = width_b,        
        ram_dual_port_regular_inst.widthad_b = widthad_b,
        ram_dual_port_regular_inst.numwords_b = numwords_b,
        ram_dual_port_regular_inst.use_output_reg = output_latency_inner_module,
        ram_dual_port_regular_inst.fpga_device = fpga_device,
        ram_dual_port_regular_inst.synthesis_ram_style = synthesis_ram_style,
        ram_dual_port_regular_inst.init_file = init_file;
   
end
endgenerate

// additional output registers if needed
reg [(width_a-1):0] read_data_a_reg[output_latency_wrapper:0];

always @(*) begin
   read_data_a_reg[0] <= read_data_a_wire;
end

always @(posedge clk)
if (clken) begin
    for (latency_num = 0; latency_num < output_latency_wrapper; latency_num = latency_num + 1) begin
       read_data_a_reg[latency_num + 1] <= read_data_a_reg[latency_num];
    end
end

assign read_data_a = read_data_a_reg[output_latency_wrapper];

reg [(width_b-1):0] read_data_b_reg[output_latency_wrapper:0];

always @(*) begin
    read_data_b_reg[0] <= read_data_b_wire;
end

always @(posedge clk)
if (clken) begin
    for (latency_num = 0; latency_num < output_latency_wrapper; latency_num = latency_num + 1) begin
        read_data_b_reg[latency_num + 1] <= read_data_b_reg[latency_num];
    end
end

assign read_data_b = read_data_b_reg[output_latency_wrapper];

endmodule

// define all the logic that will be used multiple times in different modules

`define SHLS_RAM_DUAL_PORT_INITIALIZATION      \
    initial begin                              \
        if (init_file != "")                   \
            $readmemb(init_file, ram);         \
    end

`define SHLS_RAM_DUAL_PORT_BYTE_ENABLE_LOGIC                                                                                        \
    always @ (posedge clk) begin                                                                                                    \
        if (clken) begin                                                                                                            \
            read_data_a_wire <= ram[address_a];                                                                                     \
            if (write_en_a) begin                                                                                                   \
                for(bank_num = 0; bank_num < width_be_a; bank_num = bank_num + 1) begin                                             \
                    if (byte_en_a[bank_num]) begin                                                                                  \
                        ram[address_a][bank_num * byte_width +: byte_width] <= write_data_a[bank_num * byte_width +: byte_width];   \
                    end                                                                                                             \
                end                                                                                                                 \
            end                                                                                                                     \
        end                                                                                                                         \
        if (clken) begin                                                                                                            \
            read_data_b_wire <= ram[address_b];                                                                                     \
            if (write_en_b) begin                                                                                                   \
                for(bank_num = 0; bank_num < width_be_b; bank_num = bank_num + 1) begin                                             \
                    if (byte_en_b[bank_num]) begin                                                                                  \
                        ram[address_b][bank_num * byte_width +: byte_width] <= write_data_b[bank_num * byte_width +: byte_width];   \
                    end                                                                                                             \
                end                                                                                                                 \
            end                                                                                                                     \
        end                                                                                                                         \
    end

`define SHLS_RAM_DUAL_PORT_LOGIC                        \
    always @ (posedge clk) begin                        \
        if (clken) begin                                \
            read_data_a_wire <= ram[address_a];         \
            if (write_en_a) begin                       \
                ram[address_a] <= write_data_a;         \
            end                                         \
        end                                             \
        if (clken) begin                                \
            read_data_b_wire <= ram[address_b];         \
            if (write_en_b) begin                       \
                ram[address_b] <= write_data_b;         \
            end                                         \
        end                                             \
    end 

`define SHLS_RAM_DUAL_PORT_LOGIC_OUTPUT_REG(DST_A, DST_B)                           \
    reg [(width_a-1):0] read_data_a_reg/* synthesis syn_allow_retiming = 0 */;      \
    always @(posedge clk)                                                           \
    if (clken) begin                                                                \
        read_data_a_reg <= read_data_a_wire;                                        \
    end                                                                             \
    assign DST_A = read_data_a_reg;                                                 \
    reg [(width_b-1):0] read_data_b_reg/* synthesis syn_allow_retiming = 0 */;      \
    always @(posedge clk)                                                           \
    if (clken) begin                                                                \
        read_data_b_reg <= read_data_b_wire;                                        \
    end                                                                             \
    assign DST_B = read_data_b_reg;

module cosim_ram_dual_port_byte_enabled (
	clk,
	clken,
	address_a,
	read_en_a,
	write_en_a,
	write_data_a,
	byte_en_a,
	read_data_a,
	address_b,
	read_en_b,
	write_en_b,
	write_data_b,
	byte_en_b,
	read_data_b
);

parameter  width_a = 1'd1;
parameter  widthad_a = 1'd1;
parameter  numwords_a = 1'd1;
parameter  width_be_a = 1'd1;
parameter  width_b = 1'd1;
parameter  widthad_b = 1'd1;
parameter  numwords_b = 1'd1;
parameter  width_be_b = 1'd1;
parameter  init_file = "";
parameter  use_output_reg = 0;
parameter  fpga_device = "";
parameter  synthesis_ram_style = "";
parameter  suppress_warning = 1; // recommend to turn it ON at RTL simulation when debugging post-synthesis problem
localparam  byte_width = 8;
integer bank_num;

input  clk;
input  clken;
input [(widthad_a-1):0] address_a;
output wire [(width_a-1):0] read_data_a;
reg [(width_a-1):0] read_data_a_wire;
input  read_en_a;
input  write_en_a;
input [(width_a-1):0] write_data_a;
input [width_be_a-1:0] byte_en_a;
input [(widthad_b-1):0] address_b;
output wire [(width_b-1):0] read_data_b;
reg [(width_b-1):0] read_data_b_wire;
input  read_en_b;
input  write_en_b;
input [(width_b-1):0] write_data_b;
input [width_be_b-1:0] byte_en_b;

generate
if (synthesis_ram_style == "registers" || (fpga_device == "SmartFusion2" && init_file != "") ) begin

    reg [width_a-1:0] ram [numwords_a-1:0] /* synthesis syn_ramstyle = "registers" */;
    `SHLS_RAM_DUAL_PORT_INITIALIZATION
    `SHLS_RAM_DUAL_PORT_BYTE_ENABLE_LOGIC

end else begin : ram

    reg [width_a-1:0] ram [numwords_a-1:0];
    `SHLS_RAM_DUAL_PORT_INITIALIZATION
    `SHLS_RAM_DUAL_PORT_BYTE_ENABLE_LOGIC

end
endgenerate

generate
if (use_output_reg == 1) begin

    // if using output registers
    `SHLS_RAM_DUAL_PORT_LOGIC_OUTPUT_REG(read_data_a,read_data_b)

end else begin

    // if not using output registers
    assign read_data_a = read_data_a_wire;
    assign read_data_b = read_data_b_wire;

end
endgenerate

    // Write collision check done at RTL simulation

    /* synthesis translate_off */
    always @(posedge clk) begin
       if( clken & write_en_a & write_en_b && (address_a == address_b) & |byte_en_a & |byte_en_b ) begin
	  if( |( byte_en_a & byte_en_b ) ) begin
	     $fatal(1, "Write conflict occurs at address %h (byte_en_a: 'b%b, byte_en_b: 'b%b)\n", address_a, byte_en_a, byte_en_b );
	  end
	  else if ( suppress_warning == 0 ) begin
	     $warning("Write conflict may occur at address %h depends on RTL synthesis results in later stage (byte_en_a: 'b%b, byte_en_b: 'b%b)\n", address_a, byte_en_a, byte_en_b);
	  end
       end
    end
    /* synthesis translate_on */

endmodule

module cosim_ram_dual_port_regular (
	clk,
	clken,
	address_a,
	read_en_a,
	write_en_a,
	write_data_a,
	read_data_a,
	address_b,
	read_en_b,
	write_en_b,
	write_data_b,
	read_data_b
);

parameter  width_a = 1'd1;
parameter  widthad_a = 1'd1;
parameter  numwords_a = 1'd1;
parameter  width_b = 1'd1;
parameter  widthad_b = 1'd1;
parameter  numwords_b = 1'd1;
parameter  init_file = "";
parameter  use_output_reg = 0;
parameter  fpga_device = "";
parameter  synthesis_ram_style = "";

input  clk;
input  clken;
input [(widthad_a-1):0] address_a;
output wire [(width_a-1):0] read_data_a;
reg [(width_a-1):0] read_data_a_wire;
input  read_en_a;
input  write_en_a;
input [(width_a-1):0] write_data_a;
input [(widthad_b-1):0] address_b;
output wire [(width_b-1):0] read_data_b;
reg [(width_b-1):0] read_data_b_wire;
input  read_en_b;
input  write_en_b;
input [(width_b-1):0] write_data_b;

generate
if (synthesis_ram_style == "registers" || (fpga_device == "SmartFusion2" && init_file != "") ) begin

    reg [width_a-1:0] ram [numwords_a-1:0] /* synthesis syn_ramstyle = "registers" */;
    `SHLS_RAM_DUAL_PORT_INITIALIZATION
    `SHLS_RAM_DUAL_PORT_LOGIC

end else begin : ram

    reg [width_a-1:0] ram [numwords_a-1:0];
    `SHLS_RAM_DUAL_PORT_INITIALIZATION
    `SHLS_RAM_DUAL_PORT_LOGIC

end
endgenerate

// read_data_{a,b}_int is the same net as read_data_{a,b}
wire [(width_a-1):0] read_data_a_int;
wire [(width_b-1):0] read_data_b_int;

generate
if (use_output_reg == 1) begin

    // if using output registers
    `SHLS_RAM_DUAL_PORT_LOGIC_OUTPUT_REG(read_data_a_int,read_data_b_int)

end else begin

    // if not using output registers
    assign read_data_a_int = read_data_a_wire;
    assign read_data_b_int = read_data_b_wire;

end

// To avoid inferring two port RAM when initialization is needed
// - It's observed that an inferred two RAM that requires initialized
//   content will miss the initialization configuration in the
//   synthesized circuit. To workaround this problem, we avoid
//   two port RAM to be inferred when initial content is required
//   by keeping read_data from both ports.
if ( init_file == "" || synthesis_ram_style == "registers" ||
     ( fpga_device != "" && fpga_device != "PolarFire" && fpga_device != "PolarFireSoC" ) ) begin
    assign read_data_a = read_data_a_int;
    assign read_data_b = read_data_b_int;
end
else begin
    wire [(width_a-1):0] read_data_a_int_keep /* synthesis syn_keep = 1 */;
    wire [(width_b-1):0] read_data_b_int_keep /* synthesis syn_keep = 1 */;

    assign read_data_a_int_keep = read_data_a_int;
    assign read_data_b_int_keep = read_data_b_int;

    assign read_data_a = read_data_a_int_keep;
    assign read_data_b = read_data_b_int_keep;
end

endgenerate
        
endmodule
