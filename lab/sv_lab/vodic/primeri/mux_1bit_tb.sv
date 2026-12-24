// Testbench za modul mux_1bit.
`timescale 1ns/100ps

module mux_1bit_tb;
    // ulazi modula
    logic d0, d1, sel;
    // izlazi modula
    logic y;

    mux_1bit uut (
        .d0(d0),
        .d1(d1),
        .sel(sel),
        .y(y)
    );

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars;
        $monitor("d0=%b d1=%b sel=%b | y=%b", d0, d1, sel, y);

        d0 = 0; d1 = 1; sel = 0;
        #1ns;
        assert (y === 0) else $error("ocekivano y=0");

        d0 = 1; d1 = 0; sel = 0;
        #1ns;
        assert (y === 1) else $error("ocekivano y=1");

        d0 = 0; d1 = 1; sel = 1;
        #1ns;
        assert (y === 1) else $error("ocekivano y=1");

        d0 = 1; d1 = 0; sel = 1;
        #1ns;
        assert (y === 0) else $error("ocekivano y=0");

        $display("Kraj simulacije");
        $finish;
    end
endmodule
