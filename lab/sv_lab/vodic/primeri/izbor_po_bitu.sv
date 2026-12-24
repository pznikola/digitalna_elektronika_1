// Za svaki bit posebno: sel[k] bira da li je y[k] jednako a[k] ili b[k].
module izbor_po_bitu (
    input  logic [7:0] a,
    input  logic [7:0] b,
    input  logic [7:0] sel,
    output logic [7:0] y
);
    for (genvar k = 0; k < 8; k++) begin : bit_k
        mux_1bit mux (
            .d0(a[k]),
            .d1(b[k]),
            .sel(sel[k]),
            .y(y[k])
        );
    end
endmodule
