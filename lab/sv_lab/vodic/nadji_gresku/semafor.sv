// Semafor: stanje 0 = crveno, 1 = zuto, 2 = zeleno, 3 = iskljucen (sva svetla su 0).
module semafor (
    input  logic [1:0] stanje,
    output logic       crveno,
    output logic       zuto,
    output logic       zeleno
);
    logic [2:0] svetla;

    always_comb begin
        case (stanje)
            2'd0: svetla = 3'b100;
            2'd1: svetla = 3'b010;
            2'd2: svetla = 3'b001;
        endcase
    end

    assign crveno = svetla[2];
    assign zuto   = svetla[1];
    assign zeleno = svetla[0];
endmodule
