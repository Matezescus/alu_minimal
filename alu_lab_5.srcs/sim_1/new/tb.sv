`timescale 1ns / 1ps

module tb_top;

    logic [15:0] tb_instruction;
    logic [7:0]  tb_data0;
    logic [7:0]  tb_data1;
    
    logic [7:0]  tb_out0, tb_out1, tb_out2, tb_out3;
    logic        tb_overflow_flag;
    logic        tb_zero_flag;

    top dut (
        .instruction(tb_instruction),
        .data0(tb_data0),
        .data1(tb_data1),
        .out0(tb_out0),
        .out1(tb_out1),
        .out2(tb_out2),
        .out3(tb_out3),
        .overflow_flag(tb_overflow_flag),
        .zero_flag(tb_zero_flag)
    );

    initial begin
        // Part 1
        tb_instruction = 16'hffff; tb_data0 = 8'd0; tb_data1 = 8'd0;
        #10;
        
        tb_instruction = 16'hffff; tb_data0 = 8'd255; tb_data1 = 8'd255;
        #10;
        
        tb_instruction = 16'b00_00_10_0000000000; tb_data0 = 8'd1; tb_data1 = 8'd1;
        #10;
        
        tb_instruction = 16'b00_00_10_0000000000; tb_data0 = 8'd2; tb_data1 = 8'd3;
        #10;

        // Part 2
        tb_instruction = 16'b00_00_10_0000000000; tb_data0 = 8'd0; tb_data1 = 8'd0;
        #10; 

        tb_instruction = 16'b00_00_10_0000000000; tb_data0 = 8'd200; tb_data1 = 8'd100;
        #10; 

        tb_instruction = 16'b00_01_00_0000000000; tb_data0 = 8'hAA; tb_data1 = 8'h55;
        #10; 

        #130; 
        $finish;
    end

endmodule