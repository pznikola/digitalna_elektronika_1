module tb_mux_2_1;
    timeunit 1ns;
    timeprecision 1ps;

    logic Sel, x1, x2, f_a, f_b, f_c;
    mux_2_1 UUT (.Sel(Sel), .x1(x1), .x2(x2), .f_a(f_a), .f_b(f_b), .f_c(f_c));

    initial begin
        $dumpfile("tb_mux_2_1.vcd");
        $dumpvars(0, tb_mux_2_1);
        // Svih 8 kombinacija: sva tri opisa biraju x1 za Sel=0, x2 za Sel=1.
        for (int i = 0; i < 8; i++) begin
            {Sel, x1, x2} = 3'(i);
            #10ns;
            assert (f_a === (Sel ? x2 : x1) && f_b === f_a && f_c === f_a)
                else $fatal(1, "Pogresan MUX za Sel=%b x1=%b x2=%b", Sel, x1, x2);
        end
        $display("PASS: %m, svih 8 kombinacija u tri opisa");
        $finish;
    end
endmodule
