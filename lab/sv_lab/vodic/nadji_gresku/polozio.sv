// Ispit je polozen kada je zbir poena na dva dela (svaki 0-100) bar 101.
module polozio (
    input  logic [6:0] deo1,
    input  logic [6:0] deo2,
    output logic       prolaz
);
    logic [6:0] zbir;

    assign zbir   = deo1 + deo2;
    assign prolaz = (zbir >= 7'd101);
endmodule
