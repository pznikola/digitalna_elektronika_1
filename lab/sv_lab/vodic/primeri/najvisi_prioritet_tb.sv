// Testbench za modul najvisi_prioritet.
`timescale 1ns/100ps

module najvisi_prioritet_tb;
    // ulazi modula
    logic [3:0] zahtev;
    // izlazi modula
    logic [3:0] dozvola;

    najvisi_prioritet uut (
        .zahtev(zahtev),
        .dozvola(dozvola)
    );

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars;
        $monitor("zahtev=%b | dozvola=%b", zahtev, dozvola);

        zahtev = 4'b0000;
        #1ns;
        assert (dozvola === 4'b0000) else $error("ocekivano dozvola=0000");

        zahtev = 4'b0001;
        #1ns;
        assert (dozvola === 4'b0001) else $error("ocekivano dozvola=0001");

        zahtev = 4'b0110;
        #1ns;
        assert (dozvola === 4'b0100) else $error("ocekivano dozvola=0100");

        zahtev = 4'b0111;
        #1ns;
        assert (dozvola === 4'b0100) else $error("ocekivano dozvola=0100");

        zahtev = 4'b1000;
        #1ns;
        assert (dozvola === 4'b1000) else $error("ocekivano dozvola=1000");

        zahtev = 4'b1011;
        #1ns;
        assert (dozvola === 4'b1000) else $error("ocekivano dozvola=1000");

        $display("Kraj simulacije");
        $finish;
    end
endmodule
