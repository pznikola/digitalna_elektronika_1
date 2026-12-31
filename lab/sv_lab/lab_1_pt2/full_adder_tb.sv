// Testbench za modul full_adder.
`timescale 1ns/100ps

module full_adder_tb;
    localparam TPD        = 1;   // ns, od zadavanja ulaza do provere izlaza

    logic a;
    logic b;
    logic cin;
    logic sum;
    logic cout;

    int ukupno = 0;              // broj izvrsenih testova
    int palo   = 0;              // broj testova koji nisu prosli

    full_adder DUT (
        .a(a),
        .b(b),
        .cin(cin),
        .sum(sum),
        .cout(cout)
    );

    // Zadaje ulaze, ceka TPD, poredi izlaze sa ocekivanim i ispisuje rezultat.
    task automatic proveri(input logic t_a, t_b, t_cin, sum_ok, cout_ok);
        a   = t_a;
        b   = t_b;
        cin = t_cin;
        #TPD;

        ukupno++;
        if (sum === sum_ok && cout === cout_ok) begin
            $display("[PASS]: a=%b  b=%b  cin=%b  |  sum=%b  cout=%b",
                     a, b, cin, sum, cout);
        end else begin
            palo++;
            $display("[FAIL]: a=%b  b=%b  cin=%b  |  sum=%b  cout=%b",
                     a, b, cin, sum, cout);
            $display("%23s  |  sum=%b  cout=%b  (t = %0.1f ns)",
                     "ocekivano:", sum_ok, cout_ok, $realtime);
        end
    endtask

    task automatic rezultat();
        $display("\n==============================================================================");
        if (palo == 0) $display(" REZULTAT: PASS  (proslo svih %0d testova)", ukupno);
        else           $display(" REZULTAT: FAIL  (palo %0d od %0d testova)", palo, ukupno);
        $display("==============================================================================");
    endtask

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0, full_adder_tb);

        $display("==============================================================================");
        $display(" TESTBENCH: full_adder");
        $display(" Ispis:     ulazi  |  izlazi modula");
        $display("==============================================================================");

        //      a     b     cin    ocekivano: sum   cout
        proveri(1'b0, 1'b0, 1'b0,            1'b0, 1'b0);
        proveri(1'b0, 1'b1, 1'b0,            1'b1, 1'b0);
        proveri(1'b1, 1'b0, 1'b0,            1'b1, 1'b0);
        proveri(1'b1, 1'b1, 1'b0,            1'b0, 1'b1);
        proveri(1'b0, 1'b0, 1'b1,            1'b1, 1'b0);
        proveri(1'b0, 1'b1, 1'b1,            1'b0, 1'b1);
        proveri(1'b1, 1'b0, 1'b1,            1'b0, 1'b1);
        proveri(1'b1, 1'b1, 1'b1,            1'b1, 1'b1);

        rezultat();
        $finish;
    end
endmodule
