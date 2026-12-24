// Multiplekser 3/1 od dva multipleksera 2/1 (primeri/mux_2_1.sv).
// sel = 0 bira d0, sel = 1 bira d1, a sel = 2 ili 3 bira d2.
module mux_3_1 (
    input  logic [7:0] d0,
    input  logic [7:0] d1,
    input  logic [7:0] d2,
    input  logic [1:0] sel,
    output logic [7:0] y
);
    logic [7:0] izbor01;

    mux_2_1 prvi (
        .d0(d0),
        .d1(d1),
        .sel(sel[0]),
        .y(izbor01)
    );

    mux_2_1 drugi (
        .d0(izbor_01),
        .d1(d2),
        .sel(sel[1]),
        .y(y)
    );
endmodule
