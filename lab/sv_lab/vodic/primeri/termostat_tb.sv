// Testbench za modul termostat.
`timescale 1ns/100ps

module termostat_tb;
    // ulazi modula
    logic [7:0] temp;
    // izlazi modula
    logic grejanje, hladjenje;

    termostat uut (
        .temp(temp),
        .grejanje(grejanje),
        .hladjenje(hladjenje)
    );

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars;
        $monitor("temp=%0d | grejanje=%b hladjenje=%b", temp, grejanje, hladjenje);

        temp = 8'd10;
        #1ns;
        assert (grejanje === 1 && hladjenje === 0) else $error("ocekivano grejanje=1 hladjenje=0");

        temp = 8'd17;
        #1ns;
        assert (grejanje === 1 && hladjenje === 0) else $error("ocekivano grejanje=1 hladjenje=0");

        temp = 8'd18;
        #1ns;
        assert (grejanje === 0 && hladjenje === 0) else $error("ocekivano grejanje=0 hladjenje=0");

        temp = 8'd22;
        #1ns;
        assert (grejanje === 0 && hladjenje === 0) else $error("ocekivano grejanje=0 hladjenje=0");

        temp = 8'd26;
        #1ns;
        assert (grejanje === 0 && hladjenje === 0) else $error("ocekivano grejanje=0 hladjenje=0");

        temp = 8'd27;
        #1ns;
        assert (grejanje === 0 && hladjenje === 1) else $error("ocekivano grejanje=0 hladjenje=1");

        temp = 8'd40;
        #1ns;
        assert (grejanje === 0 && hladjenje === 1) else $error("ocekivano grejanje=0 hladjenje=1");

        $display("Kraj simulacije");
        $finish;
    end
endmodule
