module tb_potpuni_sabirac_bez_provere;
    timeunit 1ns;
    timeprecision 1ps;

    logic Cin, x, y, s, Cout;
    potpuni_sabirac UUT (.Cin(Cin), .x(x), .y(y), .s(s), .Cout(Cout));

    initial begin
        $dumpfile("tb_potpuni_sabirac_bez_provere.vcd");
        $dumpvars(0, tb_potpuni_sabirac_bez_provere);

        // Menjajte ulaze i trajanje svake pobude.
        {Cin, x, y} = 3'b000; #10ns;
        {Cin, x, y} = 3'b001; #10ns;
        {Cin, x, y} = 3'b011; #10ns;
        {Cin, x, y} = 3'b111; #10ns;

        $finish;
    end
endmodule
