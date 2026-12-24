// Testbench za modul koder_prioriteta.
`timescale 1ns/100ps

module koder_prioriteta_tb;
    // ulazi modula
    logic [3:0] i;
    // izlazi modula
    logic [1:0] y;
    logic gs;

    koder_prioriteta uut (
        .i(i),
        .y(y),
        .gs(gs)
    );

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars;
        $monitor("i=%b | y=%0d gs=%b", i, y, gs);

        // nijedan ulaz nije aktivan
        i = 4'b0000;
        #1ns;
        assert (y === 2'd0 && gs === 0) else $error("ocekivano y=0 gs=0");

        i = 4'b0001;
        #1ns;
        assert (y === 2'd0 && gs === 1) else $error("ocekivano y=0 gs=1");

        i = 4'b0010;
        #1ns;
        assert (y === 2'd1 && gs === 1) else $error("ocekivano y=1 gs=1");

        i = 4'b0100;
        #1ns;
        assert (y === 2'd2 && gs === 1) else $error("ocekivano y=2 gs=1");

        i = 4'b1000;
        #1ns;
        assert (y === 2'd3 && gs === 1) else $error("ocekivano y=3 gs=1");

        // vise aktivnih ulaza: vazi najvisi
        i = 4'b0111;
        #1ns;
        assert (y === 2'd2 && gs === 1) else $error("ocekivano y=2 gs=1");

        i = 4'b1001;
        #1ns;
        assert (y === 2'd3 && gs === 1) else $error("ocekivano y=3 gs=1");

        $display("Kraj simulacije");
        $finish;
    end
endmodule
