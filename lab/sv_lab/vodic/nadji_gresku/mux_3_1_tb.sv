// Testbench za modul mux_3_1.
`timescale 1ns/100ps

module mux_3_1_tb;
    // ulazi modula
    logic [7:0] d0, d1, d2;
    logic [1:0] sel;
    // izlazi modula
    logic [7:0] y;

    mux_3_1 uut (
        .d0(d0),
        .d1(d1),
        .d2(d2),
        .sel(sel),
        .y(y)
    );

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars;
        $monitor("d0=%0d d1=%0d d2=%0d sel=%0d | y=%0d", d0, d1, d2, sel, y);

        d0 = 8'd11; d1 = 8'd22; d2 = 8'd33; sel = 2'd0;
        #1ns;
        assert (y === 8'd11) else $error("ocekivano y=11");

        d0 = 8'd11; d1 = 8'd22; d2 = 8'd33; sel = 2'd1;
        #1ns;
        assert (y === 8'd22) else $error("ocekivano y=22");

        d0 = 8'd11; d1 = 8'd22; d2 = 8'd33; sel = 2'd2;
        #1ns;
        assert (y === 8'd33) else $error("ocekivano y=33");

        d0 = 8'd11; d1 = 8'd22; d2 = 8'd33; sel = 2'd3;
        #1ns;
        assert (y === 8'd33) else $error("ocekivano y=33");

        $display("Kraj simulacije");
        $finish;
    end
endmodule
