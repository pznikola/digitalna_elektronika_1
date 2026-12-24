// Testbench za modul mreza_gejtova.
`timescale 1ns/100ps

module mreza_gejtova_tb;
    // ulazi modula
    logic a, b, c, d;
    // izlazi modula
    logic y;

    mreza_gejtova uut (
        .a(a),
        .b(b),
        .c(c),
        .d(d),
        .y(y)
    );

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars;
        $monitor("a=%b b=%b c=%b d=%b | y=%b", a, b, c, d, y);

        a = 0; b = 0; c = 0; d = 0;
        #1ns;
        assert (y === 0) else $error("ocekivano y=0");

        a = 0; b = 0; c = 0; d = 1;
        #1ns;
        assert (y === 1) else $error("ocekivano y=1");

        a = 0; b = 0; c = 1; d = 1;
        #1ns;
        assert (y === 0) else $error("ocekivano y=0");

        a = 1; b = 0; c = 1; d = 0;
        #1ns;
        assert (y === 0) else $error("ocekivano y=0");

        a = 1; b = 1; c = 1; d = 0;
        #1ns;
        assert (y === 1) else $error("ocekivano y=1");

        a = 1; b = 1; c = 0; d = 1;
        #1ns;
        assert (y === 1) else $error("ocekivano y=1");

        $display("Kraj simulacije");
        $finish;
    end
endmodule
