// Testbench za modul dekoder_3_8.
`timescale 1ns/100ps

module dekoder_3_8_tb;
    // ulazi modula
    logic [2:0] a;
    // izlazi modula
    logic [7:0] y;

    dekoder_3_8 uut (
        .a(a),
        .y(y)
    );

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars;
        $monitor("a=%0d | y=%b", a, y);

        a = 3'd0;
        #1ns;
        assert (y === 8'b00000001) else $error("ocekivano y=00000001");

        a = 3'd1;
        #1ns;
        assert (y === 8'b00000010) else $error("ocekivano y=00000010");

        a = 3'd2;
        #1ns;
        assert (y === 8'b00000100) else $error("ocekivano y=00000100");

        a = 3'd3;
        #1ns;
        assert (y === 8'b00001000) else $error("ocekivano y=00001000");

        a = 3'd4;
        #1ns;
        assert (y === 8'b00010000) else $error("ocekivano y=00010000");

        a = 3'd5;
        #1ns;
        assert (y === 8'b00100000) else $error("ocekivano y=00100000");

        a = 3'd6;
        #1ns;
        assert (y === 8'b01000000) else $error("ocekivano y=01000000");

        a = 3'd7;
        #1ns;
        assert (y === 8'b10000000) else $error("ocekivano y=10000000");

        $display("Kraj simulacije");
        $finish;
    end
endmodule
