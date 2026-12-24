// Propusta samo one bite podatka za koje je u maski 1, a ostale postavlja na 0.
module maska (
    input  logic [3:0] podatak,
    input  logic [3:0] maska_bita,
    output logic [3:0] izlaz
);
    assign izlaz = podatak && maska_bita;
endmodule
