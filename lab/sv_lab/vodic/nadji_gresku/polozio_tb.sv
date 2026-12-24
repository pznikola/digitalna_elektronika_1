// Testbench za modul polozio.
`timescale 1ns/100ps

module polozio_tb;
    // ulazi modula
    logic [6:0] deo1, deo2;
    // izlazi modula
    logic prolaz;

    polozio uut (
        .deo1(deo1),
        .deo2(deo2),
        .prolaz(prolaz)
    );

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars;
        $monitor("deo1=%0d deo2=%0d | prolaz=%b", deo1, deo2, prolaz);

        deo1 = 7'd40; deo2 = 7'd30;
        #1ns;
        assert (prolaz === 0) else $error("ocekivano prolaz=0");

        deo1 = 7'd50; deo2 = 7'd50;
        #1ns;
        assert (prolaz === 0) else $error("ocekivano prolaz=0");

        deo1 = 7'd50; deo2 = 7'd51;
        #1ns;
        assert (prolaz === 1) else $error("ocekivano prolaz=1");

        deo1 = 7'd70; deo2 = 7'd80;
        #1ns;
        assert (prolaz === 1) else $error("ocekivano prolaz=1");

        deo1 = 7'd100; deo2 = 7'd100;
        #1ns;
        assert (prolaz === 1) else $error("ocekivano prolaz=1");

        $display("Kraj simulacije");
        $finish;
    end
endmodule
