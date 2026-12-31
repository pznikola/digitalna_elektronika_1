// Testbench za modul cmp.
`timescale 1ns/100ps

module cmp_tb;
    localparam TPD        = 1;   // ns, od zadavanja ulaza do provere izlaza

    logic a;
    logic b;
    logic lin;
    logic ein;
    logic gin;
    logic lout;
    logic eout;
    logic gout;

    int ukupno = 0;              // broj izvrsenih testova
    int palo   = 0;              // broj testova koji nisu prosli

    cmp DUT (
        .a(a),
        .b(b),
        .lin(lin),
        .ein(ein),
        .gin(gin),
        .lout(lout),
        .eout(eout),
        .gout(gout)
    );

    // Zadaje ulaze, ceka TPD, poredi izlaze sa ocekivanim i ispisuje rezultat.
    task automatic proveri(input logic t_a, t_b, t_lin, t_ein, t_gin,
                           input logic lout_ok, eout_ok, gout_ok);
        a   = t_a;
        b   = t_b;
        lin = t_lin;
        ein = t_ein;
        gin = t_gin;
        #TPD;

        ukupno++;
        if (lout === lout_ok && eout === eout_ok && gout === gout_ok) begin
            $display("[PASS]: a=%b  b=%b  lin=%b  ein=%b  gin=%b  |  lout=%b  eout=%b  gout=%b",
                     a, b, lin, ein, gin, lout, eout, gout);
        end else begin
            palo++;
            $display("[FAIL]: a=%b  b=%b  lin=%b  ein=%b  gin=%b  |  lout=%b  eout=%b  gout=%b",
                     a, b, lin, ein, gin, lout, eout, gout);
            $display("%37s  |  lout=%b  eout=%b  gout=%b  (t = %0.1f ns)",
                     "ocekivano:", lout_ok, eout_ok, gout_ok, $realtime);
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
        $dumpvars(0, cmp_tb);

        $display("==============================================================================");
        $display(" TESTBENCH: cmp");
        $display(" Ispis:     ulazi  |  izlazi modula");
        $display("==============================================================================");

        //      a     b     lin   ein   gin    ocekivano: lout  eout  gout
        proveri(1'b0, 1'b0, 1'b0, 1'b1, 1'b0,             1'b0, 1'b1, 1'b0);
        proveri(1'b0, 1'b1, 1'b0, 1'b1, 1'b0,             1'b1, 1'b0, 1'b0);
        proveri(1'b1, 1'b0, 1'b0, 1'b1, 1'b0,             1'b0, 1'b0, 1'b1);
        proveri(1'b1, 1'b1, 1'b0, 1'b1, 1'b0,             1'b0, 1'b1, 1'b0);
        proveri(1'b0, 1'b0, 1'b0, 1'b0, 1'b0,             1'b0, 1'b0, 1'b0);
        proveri(1'b1, 1'b0, 1'b1, 1'b0, 1'b0,             1'b1, 1'b0, 1'b0);
        proveri(1'b0, 1'b1, 1'b0, 1'b0, 1'b1,             1'b0, 1'b0, 1'b1);
        proveri(1'b1, 1'b1, 1'b0, 1'b1, 1'b0,             1'b0, 1'b1, 1'b0);

        rezultat();
        $finish;
    end
endmodule
