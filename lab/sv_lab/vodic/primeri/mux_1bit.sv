// Multiplekser 2/1 za jedan bit.
module mux_1bit (
    input  logic d0,
    input  logic d1,
    input  logic sel,
    output logic y
);
    assign y = sel ? d1 : d0;
endmodule
