module potpuni_sabirac (
    input logic Cin, x, y,
    output logic s, Cout
);
    // Kao VHDL arhitektura LogicFunc:
    // konkurentne dodele, bez procesa.
    assign s = x ^ y ^ Cin;
    assign Cout = (x & y) | (x & Cin)
                | (y & Cin);
endmodule
