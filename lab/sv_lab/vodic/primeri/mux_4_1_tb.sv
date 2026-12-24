// Testbench za modul mux_4_1.
`timescale 1ns/100ps

module mux_4_1_tb;
    // ulazi modula
    logic [3:0] d;
    logic [1:0] sel;
    // izlazi modula
    logic y;

    mux_4_1 uut (
        .d(d),
        .sel(sel),
        .y(y)
    );

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars;
        $monitor("d=%b sel=%0d | y=%b", d, sel, y);

        d = 4'b0110; sel = 2'd0;
        #1ns;
        assert (y === 0) else $error("ocekivano y=0");

        d = 4'b0110; sel = 2'd1;
        #1ns;
        assert (y === 1) else $error("ocekivano y=1");

        d = 4'b0110; sel = 2'd2;
        #1ns;
        assert (y === 1) else $error("ocekivano y=1");

        d = 4'b0110; sel = 2'd3;
        #1ns;
        assert (y === 0) else $error("ocekivano y=0");

        d = 4'b1001; sel = 2'd0;
        #1ns;
        assert (y === 1) else $error("ocekivano y=1");

        d = 4'b1001; sel = 2'd1;
        #1ns;
        assert (y === 0) else $error("ocekivano y=0");

        d = 4'b1001; sel = 2'd2;
        #1ns;
        assert (y === 0) else $error("ocekivano y=0");

        d = 4'b1001; sel = 2'd3;
        #1ns;
        assert (y === 1) else $error("ocekivano y=1");

        $display("Kraj simulacije");
        $finish;
    end
endmodule
