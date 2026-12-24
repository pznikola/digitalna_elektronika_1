// Multiplekser 2/1 za 8-bitne podatke.
module mux_2_1 (
    input  logic [7:0] d0,
    input  logic [7:0] d1,
    input  logic       sel,     // 1: bira d1
    output logic [7:0] y
);
    assign y = sel ? d1 : d0;
endmodule
