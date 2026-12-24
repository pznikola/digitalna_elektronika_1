// Koder prioriteta 4/2: najvisi prioritet ima ulaz i[3].
module koder_prioriteta (
    input  logic [3:0] i,
    output logic [1:0] y,       // redni broj aktivnog ulaza
    output logic       gs       // 1: bar jedan ulaz je aktivan
);
    assign gs = |i;             // ILI svih ulaza

    always_comb begin
        y = 2'd0;               // pocetna vrednost
        if (i[3]) begin
            y = 2'd3;
        end else if (i[2]) begin
            y = 2'd2;
        end else if (i[1]) begin
            y = 2'd1;
        end
    end
endmodule
