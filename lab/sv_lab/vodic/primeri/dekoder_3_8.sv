// Dekoder 3/8 napravljen od dva dekodera 2/4.
module dekoder_3_8 (
    input  logic [2:0] a,
    output logic [7:0] y
);
    logic a2_n;

    assign a2_n = ~a[2];

    dekoder_2_4 donji (         // radi za a = 0..3
        .en(a2_n),
        .a(a[1:0]),
        .y(y[3:0])
    );

    dekoder_2_4 gornji (        // radi za a = 4..7
        .en(a[2]),
        .a(a[1:0]),
        .y(y[7:4])
    );
endmodule
