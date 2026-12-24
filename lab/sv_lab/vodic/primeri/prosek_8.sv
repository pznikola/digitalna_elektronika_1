// Srednja vrednost dva neoznacena 8-bitna broja (zaokruzena nanize).
module prosek_8 (
    input  logic [7:0] a,
    input  logic [7:0] b,
    output logic [7:0] prosek
);
    logic [8:0] zbir;           // 9 bita: zbir je do 510

    assign zbir   = {1'b0, a} + {1'b0, b};
    assign prosek = zbir[8:1];  // deljenje sa 2
endmodule
