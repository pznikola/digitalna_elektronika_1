// Testbench za modul prosek_8.
`timescale 1ns/100ps

module prosek_8_tb;
    // ulazi modula
    logic [7:0] a, b;
    // izlazi modula
    logic [7:0] prosek;

    prosek_8 uut (
        .a(a),
        .b(b),
        .prosek(prosek)
    );

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars;
        $monitor("a=%0d b=%0d | prosek=%0d", a, b, prosek);

        a = 8'd10; b = 8'd20;
        #1ns;
        assert (prosek === 8'd15) else $error("ocekivano prosek=15");

        // zaokruzivanje nanize
        a = 8'd7; b = 8'd8;
        #1ns;
        assert (prosek === 8'd7) else $error("ocekivano prosek=7");

        // zbir 300 ne staje u 8 bita
        a = 8'd200; b = 8'd100;
        #1ns;
        assert (prosek === 8'd150) else $error("ocekivano prosek=150");

        a = 8'd255; b = 8'd255;
        #1ns;
        assert (prosek === 8'd255) else $error("ocekivano prosek=255");

        $display("Kraj simulacije");
        $finish;
    end
endmodule
