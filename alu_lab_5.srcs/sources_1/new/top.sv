module top(
    input  logic [15:0] instruction,
    input  logic [7:0]  data0,
    input  logic [7:0]  data1,
    output logic [7:0]  out0, out1, out2, out3,
    output logic        overflow_flag,
    output logic        zero_flag
);
    // Decodificare instructiune 
    logic [1:0] op_sel      = instruction[11:10]; // operation
    logic [1:0] type_sel    = instruction[13:12]; // operation_type
    logic [1:0] out_loc_sel = instruction[15:14]; // output_location

    // Fire intermediare
    logic [7:0] w_sr, w_sl, w_add, w_sub;
    logic [7:0] w_and, w_or, w_xor, w_spec;
    logic [7:0] m_arith_out, m_logic_out, res_final;

    // Instantieri
    shift_right_block i0 (data0, data1, w_sr);
    shift_left_block  i1 (data0, data1, w_sl);
    add_block         i2 (data0, data1, w_add, overflow_flag);
    sub_block         i3 (data0, data1, w_sub);
    and_block         i4 (data0, data1, w_and);
    or_block          i5 (data0, data1, w_or);
    xor_block         i6 (data0, data1, w_xor);
    special           i7 (data0, data1, w_spec);

    // Selectie operatii (Mux-uri)
    mux4 m_arith (w_sr, w_sl, w_add, w_sub, op_sel, m_arith_out);
    mux4 m_logic (w_and, w_or, w_xor, 8'd1, op_sel, m_logic_out); // in3 = 1 conform schemei
    
    // Selectie finala tip operatie
    mux4 m_main  (m_arith_out, m_logic_out, 8'd0, w_spec, type_sel, res_final);

    // Distributie rezultat si flag-uri [cite: 68, 69]
    demux4  d_inst (res_final, out_loc_sel, out0, out1, out2, out3);
    comp_eq c_inst (res_final, 8'd0, zero_flag);

endmodule