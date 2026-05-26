module special(
    input  logic [7:0] in0, in1,
    output logic [7:0] out0
);
    always_comb begin
        // 1 daca msb si lsb ai ambelor intrari sunt egale toate intre ele, 0 in rest 
        if ((in0[7] == in0[0]) && (in0[0] == in1[7]) && (in1[7] == in1[0])) begin
            out0 = 8'd1;
        end else begin
            out0 = 8'd0;
        end
    end
endmodule