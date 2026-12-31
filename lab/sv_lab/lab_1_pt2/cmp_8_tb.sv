// Testbench za modul cmp_8.
`timescale 1ns/100ps

module cmp_8_tb;
    localparam TPD        = 10;  // ns, od zadavanja ulaza do provere izlaza
    localparam MAX_FAIL   = 10;  // najvise ispisanih gresaka po grupi testova
    localparam ISPISI_SVE = 0;   // 1: ispisi svaki test i u velikim grupama

    logic [7:0] a;
    logic [7:0] b;
    logic       l;
    logic       e;
    logic       g;

    int ukupno = 0;              // broj izvrsenih testova
    int palo   = 0;              // broj testova koji nisu prosli
    int grupa_ukupno, grupa_palo;
    bit ispisi_pass;             // da li se u tekucoj grupi ispisuje i svaki uspesan test

    cmp_8 DUT (
        .a(a),
        .b(b),
        .l(l),
        .e(e),
        .g(g)
    );

    // Zadaje ulaze, ceka TPD, poredi izlaze sa ocekivanim i ispisuje rezultat.
    task automatic proveri(input logic [7:0] t_a, t_b);
        logic l_ok;
        logic e_ok;
        logic g_ok;

        a = t_a;
        b = t_b;
        #TPD;

        // Neoznaceni brojevi: tacno jedan izlaz je 1.
        l_ok = (t_a <  t_b);
        e_ok = (t_a == t_b);
        g_ok = (t_a >  t_b);

        ukupno++;
        grupa_ukupno++;
        if (l === l_ok && e === e_ok && g === g_ok) begin
            if (ispisi_pass)
                $display("[PASS]: a=%3d (0x%h)  b=%3d (0x%h)  |  l=%b  e=%b  g=%b",
                         a, a, b, b, l, e, g);
        end else begin
            palo++;
            grupa_palo++;
            if (grupa_palo <= MAX_FAIL) begin
                $display("[FAIL]: a=%3d (0x%h)  b=%3d (0x%h)  |  l=%b  e=%b  g=%b",
                         a, a, b, b, l, e, g);
                $display("%34s  |  l=%b  e=%b  g=%b  (t = %0.1f ns)",
                         "ocekivano:", l_ok, e_ok, g_ok, $realtime);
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
        $dumpvars(0, cmp_8_tb);

        $display("==============================================================================");
        $display(" TESTBENCH: cmp_8");
        $display(" Ispis:     ulazi  |  izlazi modula");
        $display("==============================================================================");

        nova_grupa("Pojedinacni primeri", 1);
        proveri(8'h00, 8'h00);   // jednaki
        proveri(8'h00, 8'h01);
        proveri(8'h01, 8'h00);
        proveri(8'h7F, 8'h80);   // razlikuju se u svim bitima
        proveri(8'h80, 8'h7F);
        proveri(8'hFF, 8'hFF);   // jednaki
        proveri(8'hFF, 8'h00);
        proveri(8'h00, 8'hFF);
        kraj_grupe();

        nova_grupa("Svi parovi a, b = 0..31", 0);
        for (int i = 0; i <= 31; i++) begin
            for (int j = 0; j <= 31; j++) begin
                proveri(i, j);
            end
        end
        kraj_grupe();

        rezultat();
        $finish;
    end
endmodule
