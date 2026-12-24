// Poredjenje temperature sa dve granice.
module termostat (
    input  logic [7:0] temp,
    output logic       grejanje,
    output logic       hladjenje
);
    assign grejanje  = (temp < 8'd18);
    assign hladjenje = (temp > 8'd26);
endmodule
