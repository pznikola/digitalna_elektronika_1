// Testbench za modul maska.
`timescale 1ns/100ps

module maska_tb;
    // ulazi modula
    logic [3:0] podatak, maska_bita;
    // izlazi modula
    logic [3:0] izlaz;

    maska uut (
        .podatak(podatak),
        .maska_bita(maska_bita),
        .izlaz(izlaz)
    );

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars;
        $monitor("podatak=%b maska_bita=%b | izlaz=%b", podatak, maska_bita, izlaz);

        podatak = 4'b1011; maska_bita = 4'b1111;
        #1ns;
        assert (izlaz === 4'b1011) else $error("ocekivano izlaz=1011");

        podatak = 4'b1011; maska_bita = 4'b0110;
        #1ns;
        assert (izlaz === 4'b0010) else $error("ocekivano izlaz=0010");

        podatak = 4'b1011; maska_bita = 4'b0000;
        #1ns;
        assert (izlaz === 4'b0000) else $error("ocekivano izlaz=0000");

        $display("Kraj simulacije");
        $finish;
    end
endmodule
