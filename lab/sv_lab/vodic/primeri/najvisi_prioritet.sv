// Od cetiri zahteva propusta samo onaj koji ima najvisi prioritet.
module najvisi_prioritet (
    input  logic [3:0] zahtev,
    output logic [3:0] dozvola
);
    logic [1:0] broj;           // iste sirine kao port y kodera
    logic       ima;

    koder_prioriteta koder   (.i(zahtev), .y(broj), .gs(ima));
    dekoder_2_4      dekoder (.en(ima), .a(broj), .y(dozvola));
endmodule
