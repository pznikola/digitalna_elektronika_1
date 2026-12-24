// Testbench za modul rezervoar.
`timescale 1ns/100ps

module rezervoar_tb;
    // ulazi modula
    logic ukljucen;
    logic [1:0] nivo;
    // izlazi modula
    logic [3:0] led;
    logic alarm;

    rezervoar uut (
        .ukljucen(ukljucen),
        .nivo(nivo),
        .led(led),
        .alarm(alarm)
    );

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars;
        $monitor("ukljucen=%b nivo=%0d | led=%b alarm=%b", ukljucen, nivo, led, alarm);

        ukljucen = 1; nivo = 2'd0;
        #1ns;
        assert (led === 4'b0001 && alarm === 0) else $error("ocekivano led=0001 alarm=0");

        ukljucen = 1; nivo = 2'd1;
        #1ns;
        assert (led === 4'b0011 && alarm === 0) else $error("ocekivano led=0011 alarm=0");

        ukljucen = 1; nivo = 2'd2;
        #1ns;
        assert (led === 4'b0111 && alarm === 0) else $error("ocekivano led=0111 alarm=0");

        ukljucen = 1; nivo = 2'd3;
        #1ns;
        assert (led === 4'b1111 && alarm === 1) else $error("ocekivano led=1111 alarm=1");

        ukljucen = 0; nivo = 2'd0;
        #1ns;
        assert (led === 4'b0000 && alarm === 0) else $error("ocekivano led=0000 alarm=0");

        ukljucen = 0; nivo = 2'd1;
        #1ns;
        assert (led === 4'b0000 && alarm === 0) else $error("ocekivano led=0000 alarm=0");

        ukljucen = 0; nivo = 2'd2;
        #1ns;
        assert (led === 4'b0000 && alarm === 0) else $error("ocekivano led=0000 alarm=0");

        ukljucen = 0; nivo = 2'd3;
        #1ns;
        assert (led === 4'b0000 && alarm === 0) else $error("ocekivano led=0000 alarm=0");

        $display("Kraj simulacije");
        $finish;
    end
endmodule
