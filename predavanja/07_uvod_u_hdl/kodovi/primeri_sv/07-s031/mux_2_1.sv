module mux_2_1 (
    input logic Sel, x1, x2,
    output logic f_a, f_b, f_c
);
    // 1. Konkurentna dodela (dataflow).
    assign f_a = Sel ? x2 : x1;
    // 2. Proces: podrazumevana vrednost,
    //    pa uslovna dodela (drugi zapis).
    always_comb begin
        f_b = x1;
        if (Sel) f_b = x2;
    end
    // 3. Proces: svaka grana dodeljuje
    //    (potpun opis, bez zadrzavanja).
    always_comb begin
        if (Sel) f_c = x2;
        else     f_c = x1;
    end
endmodule
