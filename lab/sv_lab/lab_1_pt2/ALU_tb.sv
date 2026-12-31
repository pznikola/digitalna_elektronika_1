// Testbench za modul ALU.
`timescale 1ns/100ps

module ALU_tb;
    localparam TPD        = 10;  // ns, od zadavanja ulaza do provere izlaza
    localparam MAX_FAIL   = 10;  // najvise ispisanih gresaka po grupi testova
    localparam ISPISI_SVE = 0;   // 1: ispisi svaki test i u velikim grupama

    logic [1:0] opc_i;
    logic [7:0] a_i;
    logic [7:0] b_i;
    logic [7:0] res_o;
    logic       ovf_o;
    logic       zero_o;

    int ukupno = 0;              // broj izvrsenih testova
    int palo   = 0;              // broj testova koji nisu prosli
    int grupa_ukupno, grupa_palo;
    bit ispisi_pass;             // da li se u tekucoj grupi ispisuje i svaki uspesan test

    ALU DUT (
        .a_i(a_i),
        .b_i(b_i),
        .opc_i(opc_i),
        .res_o(res_o),
        .ovf_o(ovf_o),
        .zero_o(zero_o)
    );

    // Zadaje ulaze, ceka TPD, poredi izlaze sa ocekivanim i ispisuje rezultat.
    task automatic proveri(input logic [1:0] t_opc, input logic [7:0] t_a, t_b);
        logic [7:0] res_ok;
        logic       ovf_ok;
        logic       zero_ok;
        logic       cout;
        string      naziv;

        opc_i = t_opc;
        a_i   = t_a;
        b_i   = t_b;
        #TPD;

        ovf_ok = 1'b0;
        case (t_opc)
            2'b00: begin
                naziv  = "MAX";
                res_ok = (t_a >= t_b) ? t_a : t_b;
            end
            2'b01: begin
                naziv  = "MIN";
                res_ok = (t_a <= t_b) ? t_a : t_b;
            end
            2'b10: begin                                   // ovf_o je izlazni prenos
                naziv  = "ADD";
                {cout, res_ok} = {1'b0, t_a} + {1'b0, t_b};
                ovf_ok = cout;
            end
            default: begin                                 // a + ~b + 1; ovf_o je pozajmica
                naziv  = "SUB";
                {cout, res_ok} = {1'b0, t_a} + {1'b0, ~t_b} + 9'd1;
                ovf_ok = ~cout;
            end
        endcase
        zero_ok = (res_ok == 8'h00);

        ukupno++;
        grupa_ukupno++;
        if (res_o === res_ok && ovf_o === ovf_ok && zero_o === zero_ok) begin
            if (ispisi_pass)
                $display("[PASS]: %s  a_i=%3d (0x%h)  b_i=%3d (0x%h)  opc_i=%b  |  res_o=%3d (0x%h)  ovf_o=%b  zero_o=%b",
                         naziv, a_i, a_i, b_i, b_i, opc_i, res_o, res_o, ovf_o, zero_o);
        end else begin
            palo++;
            grupa_palo++;
            if (grupa_palo <= MAX_FAIL) begin
                $display("[FAIL]: %s  a_i=%3d (0x%h)  b_i=%3d (0x%h)  opc_i=%b  |  res_o=%3d (0x%h)  ovf_o=%b  zero_o=%b",
                         naziv, a_i, a_i, b_i, b_i, opc_i, res_o, res_o, ovf_o, zero_o);
                $display("%53s  |  res_o=%3d (0x%h)  ovf_o=%b  zero_o=%b  (t = %0.1f ns)",
                         "ocekivano:", res_ok, res_ok, ovf_ok, zero_ok, $realtime);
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
        $dumpvars(0, ALU_tb);

        $display("==============================================================================");
        $display(" TESTBENCH: ALU");
        $display(" Ispis:     ulazi  |  izlazi modula");
        $display("==============================================================================");

        nova_grupa("Maksimum (opc_i = 00)", 1);
        proveri(2'b00, 8'h00, 8'h00);   // jednaki, zero_o = 1
        proveri(2'b00, 8'h01, 8'h02);
        proveri(2'b00, 8'hFF, 8'h00);
        kraj_grupe();

        nova_grupa("Minimum (opc_i = 01)", 1);
        proveri(2'b01, 8'h00, 8'h00);   // jednaki, zero_o = 1
        proveri(2'b01, 8'h01, 8'h02);
        proveri(2'b01, 8'hFF, 8'h00);   // zero_o = 1
        kraj_grupe();

        nova_grupa("Sabiranje (opc_i = 10)", 1);
        proveri(2'b10, 8'h00, 8'h00);
        proveri(2'b10, 8'h05, 8'h03);
        proveri(2'b10, 8'hFF, 8'h01);   // prekoracenje
        proveri(2'b10, 8'h80, 8'h80);   // prekoracenje i zero_o = 1
        kraj_grupe();

        nova_grupa("Oduzimanje (opc_i = 11)", 1);
        proveri(2'b11, 8'h07, 8'h03);   // bez pozajmice
        proveri(2'b11, 8'h03, 8'h07);   // pozajmica
        proveri(2'b11, 8'h00, 8'h01);   // pozajmica
        proveri(2'b11, 8'h10, 8'h10);   // zero_o = 1
        kraj_grupe();

        nova_grupa("Svi parovi a_i, b_i = 0..15, sve cetiri operacije", 0);
        for (int i = 0; i <= 15; i++) begin
            for (int j = 0; j <= 15; j++) begin
                proveri(2'b00, i, j);
                proveri(2'b01, i, j);
                proveri(2'b10, i, j);
                proveri(2'b11, i, j);
            end
        end
        kraj_grupe();

        rezultat();
        $finish;
    end
endmodule
