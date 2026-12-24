// Testbench za modul semafor.
`timescale 1ns/100ps

module semafor_tb;
    // ulazi modula
    logic [1:0] stanje;
    // izlazi modula
    logic crveno, zuto, zeleno;

    semafor uut (
        .stanje(stanje),
        .crveno(crveno),
        .zuto(zuto),
        .zeleno(zeleno)
    );

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars;
        $monitor("stanje=%0d | crveno=%b zuto=%b zeleno=%b", stanje, crveno, zuto, zeleno);

        stanje = 2'd0;
        #1ns;
        assert (crveno === 1 && zuto === 0 && zeleno === 0) else $error("ocekivano crveno=1 zuto=0 zeleno=0");

        stanje = 2'd1;
        #1ns;
        assert (crveno === 0 && zuto === 1 && zeleno === 0) else $error("ocekivano crveno=0 zuto=1 zeleno=0");

        stanje = 2'd2;
        #1ns;
        assert (crveno === 0 && zuto === 0 && zeleno === 1) else $error("ocekivano crveno=0 zuto=0 zeleno=1");

        stanje = 2'd3;
        #1ns;
        assert (crveno === 0 && zuto === 0 && zeleno === 0) else $error("ocekivano crveno=0 zuto=0 zeleno=0");

        $display("Kraj simulacije");
        $finish;
    end
endmodule
