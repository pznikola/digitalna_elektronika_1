module tb_mux_2_1_bez_provere;
    timeunit 1ns;
    timeprecision 1ps;

    logic Sel, x1, x2, f_a, f_b, f_c;
    mux_2_1 UUT (.Sel(Sel), .x1(x1), .x2(x2), .f_a(f_a), .f_b(f_b), .f_c(f_c));

    initial begin
        $dumpfile("tb_mux_2_1_bez_provere.vcd");
        $dumpvars(0, tb_mux_2_1_bez_provere);

        // Menjajte ulaze i trajanje svake pobude.
        Sel = 0; x1 = 0; x2 = 1; #10ns;
        x1 = 1;                  #10ns;
        Sel = 1;                 #10ns;
        x2 = 0;                  #10ns;
        x1 = 0;                  #10ns;

        $finish;
    end
endmodule
