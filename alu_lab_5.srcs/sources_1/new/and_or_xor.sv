module and_block(input logic [7:0] in0, in1, output logic [7:0] out0);
    assign out0 = in0 & in1;
endmodule

module or_block(input logic [7:0] in0, in1, output logic [7:0] out0);
    assign out0 = in0 | in1;
endmodule

module xor_block(input logic [7:0] in0, in1, output logic [7:0] out0);
    assign out0 = in0 ^ in1;
endmodule