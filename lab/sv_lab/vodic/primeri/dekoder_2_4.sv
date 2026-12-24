// Dekoder 2/4 sa dozvolom rada.
module dekoder_2_4 (
    input  logic       en,      // 1: dekoder radi, 0: svi izlazi su 0
    input  logic [1:0] a,
    output logic [3:0] y
);
    always_comb begin
        y = 4'b0000;            // pocetna vrednost
        if (en) begin
            case (a)
                2'b00:   y = 4'b0001;
                2'b01:   y = 4'b0010;
                2'b10:   y = 4'b0100;
                2'b11:   y = 4'b1000;
                default: y = 4'b0000;
            endcase
        end
    end
endmodule
