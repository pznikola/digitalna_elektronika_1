// Testbench za modul adder_8.
`timescale 1ns/100ps

module adder_8_tb;
    localparam TPD        = 10;  // ns, od zadavanja ulaza do provere izlaza
    localparam MAX_FAIL   = 10;  // najvise ispisanih gresaka po grupi testova
    localparam ISPISI_SVE = 0;   // 1: ispisi svaki test i u velikim grupama

    logic [7:0] a;
    logic [7:0] b;
    logic       cin;
    logic [7:0] sum;
    logic       cout;

    int ukupno = 0;              // broj izvrsenih testova
    int palo   = 0;              // broj testova koji nisu prosli
    int grupa_ukupno, grupa_palo;
    bit ispisi_pass;             // da li se u tekucoj grupi ispisuje i svaki uspesan test

    adder_8 DUT (
        .a(a),
        .b(b),
        .cin(cin),
        .sum(sum),
        .cout(cout)
    );

    // Zadaje ulaze, ceka TPD, poredi izlaze sa ocekivanim i ispisuje rezultat.
    task automatic proveri(input logic [7:0] t_a, t_b, input logic t_cin);
        logic [7:0] sum_ok;
        logic       cout_ok;

        a   = t_a;
        b   = t_b;
        cin = t_cin;
        #TPD;

        {cout_ok, sum_ok} = {1'b0, t_a} + {1'b0, t_b} + {8'b0, t_cin};

        ukupno++;
        grupa_ukupno++;
        if (sum === sum_ok && cout === cout_ok) begin
            if (ispisi_pass)
                $display("[PASS]: a=%3d (0x%h)  b=%3d (0x%h)  cin=%b  |  sum=%3d (0x%h)  cout=%b",
                         a, a, b, b, cin, sum, sum, cout);
        end else begin
            palo++;
            grupa_palo++;
            if (grupa_palo <= MAX_FAIL) begin
                $display("[FAIL]: a=%3d (0x%h)  b=%3d (0x%h)  cin=%b  |  sum=%3d (0x%h)  cout=%b",
                         a, a, b, b, cin, sum, sum, cout);
                $display("%41s  |  sum=%3d (0x%h)  cout=%b  (t = %0.1f ns)",
                         "ocekivano:", sum_ok, sum_ok, cout_ok, $realtime);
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
        $dumpvars(0, adder_8_tb);

        $display("==============================================================================");
        $display(" TESTBENCH: adder_8");
        $display(" Ispis:     ulazi  |  izlazi modula");
        $display("==============================================================================");

        nova_grupa("Pojedinacni primeri", 1);
        proveri(8'h00, 8'h00, 1'b0);
        proveri(8'h05, 8'h03, 1'b0);   // 5 + 3
        proveri(8'hFF, 8'h01, 1'b0);   // izlazni prenos
        proveri(8'h0A, 8'h14, 1'b1);   // 10 + 20 + 1
        proveri(8'hAA, 8'h55, 1'b1);   // 170 + 85 + 1, izlazni prenos
        kraj_grupe();

        nova_grupa("Svi parovi a, b = 0..15, za cin = 0 i cin = 1", 0);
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
