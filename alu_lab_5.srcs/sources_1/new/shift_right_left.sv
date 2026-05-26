module shift_right_block(input logic [7:0] in0, in1, output logic [7:0] out0);
    assign out0 = in0 >> in1; // Shifteaza pe in0 cu in1 
endmodule

module shift_left_block(input logic [7:0] in0, in1, output logic [7:0] out0);
    assign out0 = in0 << in1;
endmodule