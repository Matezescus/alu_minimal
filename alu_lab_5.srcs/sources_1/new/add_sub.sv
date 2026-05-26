module add_block(
    input  logic [7:0] in0, in1,
    output logic [7:0] out0,
    output logic       overflow
);
    // Overflow flag: 1 daca suma depaseste 8 biti 
    assign {overflow, out0} = in0 + in1;
endmodule

module sub_block(
    input  logic [7:0] in0, in1, 
    output logic [7:0] out0
);
    assign out0 = in0 - in1;
endmodule