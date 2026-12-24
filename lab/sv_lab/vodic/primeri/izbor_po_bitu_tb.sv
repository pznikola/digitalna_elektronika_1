// Testbench za modul izbor_po_bitu.
`timescale 1ns/100ps

module izbor_po_bitu_tb;
    // ulazi modula
    logic [7:0] a, b, sel;
    // izlazi modula
    logic [7:0] y;

    izbor_po_bitu uut (
        .a(a),
        .b(b),
        .sel(sel),
        .y(y)
    );

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars;
        $monitor("a=%b b=%b sel=%b | y=%b", a, b, sel, y);

        a = 8'b11110000; b = 8'b00001111; sel = 8'b00000000;
        #1ns;
        assert (y === 8'b11110000) else $error("ocekivano y=11110000");

        a = 8'b11110000; b = 8'b00001111; sel = 8'b11111111;
        #1ns;
        assert (y === 8'b00001111) else $error("ocekivano y=00001111");

        a = 8'b11110000; b = 8'b00001111; sel = 8'b00111100;
        #1ns;
        assert (y === 8'b11001100) else $error("ocekivano y=11001100");

        a = 8'b10101010; b = 8'b11001100; sel = 8'b11110000;
        #1ns;
        assert (y === 8'b11001010) else $error("ocekivano y=11001010");

        $display("Kraj simulacije");
        $finish;
    end
endmodule
