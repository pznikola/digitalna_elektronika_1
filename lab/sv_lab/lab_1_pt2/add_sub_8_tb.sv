// Testbench za modul add_sub_8.
`timescale 1ns/100ps

module add_sub_8_tb;
    localparam TPD        = 10;  // ns, od zadavanja ulaza do provere izlaza
    localparam MAX_FAIL   = 10;  // najvise ispisanih gresaka po grupi testova
    localparam ISPISI_SVE = 0;   // 1: ispisi svaki test i u velikim grupama

    logic [7:0] a;
    logic [7:0] b;
    logic       sel;
    logic [7:0] sumb;
    logic       ovf;

    int ukupno = 0;              // broj izvrsenih testova
    int palo   = 0;              // broj testova koji nisu prosli
    int grupa_ukupno, grupa_palo;
    bit ispisi_pass;             // da li se u tekucoj grupi ispisuje i svaki uspesan test

    add_sub_8 DUT (
        .a(a),
        .b(b),
        .sel(sel),
        .sumb(sumb),
        .ovf(ovf)
    );

    // Zadaje ulaze, ceka TPD, poredi izlaze sa ocekivanim i ispisuje rezultat.
    task automatic proveri(input logic [7:0] t_a, t_b, input logic t_sel);
        logic [7:0] sumb_ok;
        logic       ovf_ok;
        logic       cout;

        a   = t_a;
        b   = t_b;
        sel = t_sel;
        #TPD;

        if (t_sel == 1'b0) begin
            // a + b; ovf je izlazni prenos
            {cout, sumb_ok} = {1'b0, t_a} + {1'b0, t_b};
            ovf_ok = cout;
        end else begin
            // a - b = a + ~b + 1; ovf je pozajmica, tj. komplement izlaznog prenosa
            {cout, sumb_ok} = {1'b0, t_a} + {1'b0, ~t_b} + 9'd1;
            ovf_ok = ~cout;
        end

        ukupno++;
        grupa_ukupno++;
        if (sumb === sumb_ok && ovf === ovf_ok) begin
            if (ispisi_pass)
                $display("[PASS]: %s  a=%3d (0x%h)  b=%3d (0x%h)  sel=%b  |  sumb=%3d (0x%h)  ovf=%b",
                         sel ? "SUB" : "ADD", a, a, b, b, sel, sumb, sumb, ovf);
        end else begin
            palo++;
            grupa_palo++;
            if (grupa_palo <= MAX_FAIL) begin
                $display("[FAIL]: %s  a=%3d (0x%h)  b=%3d (0x%h)  sel=%b  |  sumb=%3d (0x%h)  ovf=%b",
                         sel ? "SUB" : "ADD", a, a, b, b, sel, sumb, sumb, ovf);
                $display("%46s  |  sumb=%3d (0x%h)  ovf=%b  (t = %0.1f ns)",
                         "ocekivano:", sumb_ok, sumb_ok, ovf_ok, $realtime);
            end
        end
    endtask

    // Pocetak grupe testova; detaljno = 0 za velike grupe: ispisuju se samo greske i zbir.
    task automatic nova_grupa(input string naziv, input bit detaljno);
        $display("\n--- %s", naziv);
        grupa_ukupno = 0;
        grupa_palo   = 0;
        ispisi_pass  = detaljno || (ISPISI_SVE != 0);
    endtask

    task automatic kraj_grupe();
        if (grupa_palo > MAX_FAIL)
            $display("        ... i jos %0d gresaka koje nisu ispisane", grupa_palo - MAX_FAIL);
        if (grupa_palo > 0)
            $display("[FAIL]: palo %0d od %0d testova u grupi", grupa_palo, grupa_ukupno);
        else if (!ispisi_pass)
            $display("[PASS]: proslo svih %0d testova u grupi", grupa_ukupno);
    endtask

    task automatic rezultat();
        $display("\n==============================================================================");
        if (palo == 0) $display(" REZULTAT: PASS  (proslo svih %0d testova)", ukupno);
        else           $display(" REZULTAT: FAIL  (palo %0d od %0d testova)", palo, ukupno);
        $display("==============================================================================");
    endtask

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0, add_sub_8_tb);

        $display("==============================================================================");
        $display(" TESTBENCH: add_sub_8");
        $display(" Ispis:     ulazi  |  izlazi modula");
        $display("==============================================================================");

        nova_grupa("Sabiranje (sel = 0)", 1);
        proveri(8'h00, 8'h00, 1'b0);
        proveri(8'h05, 8'h03, 1'b0);
        proveri(8'hFF, 8'h01, 1'b0);   // prekoracenje
        proveri(8'hAA, 8'h55, 1'b0);
        kraj_grupe();

        nova_grupa("Oduzimanje (sel = 1)", 1);
        proveri(8'h07, 8'h03, 1'b1);   // 7 - 3 = 4, bez pozajmice
        proveri(8'h03, 8'h07, 1'b1);   // 3 - 7, pozajmica
        proveri(8'h00, 8'h01, 1'b1);   // 0 - 1, pozajmica
        proveri(8'hFF, 8'hFF, 1'b1);   // 255 - 255 = 0, bez pozajmice
        kraj_grupe();

        nova_grupa("Svi parovi a, b = 0..15, sabiranje i oduzimanje", 0);
        for (int i = 0; i <= 15; i++) begin
            for (int j = 0; j <= 15; j++) begin
                proveri(i, j, 1'b0);
                proveri(i, j, 1'b1);
            end
        end
        kraj_grupe();

        rezultat();
        $finish;
    end
endmodule
