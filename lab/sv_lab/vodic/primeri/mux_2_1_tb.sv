// Testbench za modul mux_2_1.
`timescale 1ns/100ps

module mux_2_1_tb;
    // ulazi modula
    logic [7:0] d0, d1;
    logic sel;
    // izlazi modula
    logic [7:0] y;

    mux_2_1 uut (
        .d0(d0),
        .d1(d1),
        .sel(sel),
        .y(y)
    );

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars;
        $monitor("d0=%0d d1=%0d sel=%b | y=%0d", d0, d1, sel, y);

        d0 = 8'd15; d1 = 8'd200; sel = 0;
        #1ns;
        assert (y === 8'd15) else $error("ocekivano y=15");

        d0 = 8'd15; d1 = 8'd200; sel = 1;
        #1ns;
        assert (y === 8'd200) else $error("ocekivano y=200");

        d0 = 8'd15; d1 = 8'd7;   sel = 1;
        #1ns;
        assert (y === 8'd7) else $error("ocekivano y=7");

        $display("Kraj simulacije");
        $finish;
    end
endmodule
