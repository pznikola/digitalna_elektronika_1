module tb_potpuni_sabirac;
    timeunit 1ns;
    timeprecision 1ps;

    logic Cin, x, y, s, Cout;
    potpuni_sabirac UUT (.Cin(Cin), .x(x), .y(y), .s(s), .Cout(Cout));

    initial begin
        $dumpfile("tb_potpuni_sabirac.vcd");
        $dumpvars(0, tb_potpuni_sabirac);
        // Svih 8 kombinacija: x + y + Cin = 2*Cout + s.
        for (int i = 0; i < 8; i++) begin
            {Cin, x, y} = 3'(i);
            #10ns;
            assert ({Cout, s} === 2'(x + y + Cin))
                else $fatal(1, "Pogresan zbir za Cin=%b x=%b y=%b", Cin, x, y);
        end
        $display("PASS: %m, svih 8 redova funkcionalne tabele");
        $finish;
    end
endmodule
