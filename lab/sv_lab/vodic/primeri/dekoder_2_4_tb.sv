// Testbench za modul dekoder_2_4.
`timescale 1ns/100ps

module dekoder_2_4_tb;
    // ulazi modula
    logic en;
    logic [1:0] a;
    // izlazi modula
    logic [3:0] y;

    dekoder_2_4 uut (
        .en(en),
        .a(a),
        .y(y)
    );

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars;
        $monitor("en=%b a=%0d | y=%b", en, a, y);

        en = 1; a = 2'd0;
        #1ns;
        assert (y === 4'b0001) else $error("ocekivano y=0001");

        en = 1; a = 2'd1;
        #1ns;
        assert (y === 4'b0010) else $error("ocekivano y=0010");

        en = 1; a = 2'd2;
        #1ns;
        assert (y === 4'b0100) else $error("ocekivano y=0100");

        en = 1; a = 2'd3;
        #1ns;
        assert (y === 4'b1000) else $error("ocekivano y=1000");

        en = 0; a = 2'd0;
        #1ns;
        assert (y === 4'b0000) else $error("ocekivano y=0000");

        en = 0; a = 2'd1;
        #1ns;
        assert (y === 4'b0000) else $error("ocekivano y=0000");

        en = 0; a = 2'd2;
        #1ns;
        assert (y === 4'b0000) else $error("ocekivano y=0000");

        en = 0; a = 2'd3;
        #1ns;
        assert (y === 4'b0000) else $error("ocekivano y=0000");

        $display("Kraj simulacije");
        $finish;
    end
endmodule
