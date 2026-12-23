// Testbench za modul alarm_pojas, napisan na osnovu sablona tb_sablon.sv.

// vremenska jedinica / preciznost (ne menja se)
`timescale 1ns/100ps

// 1. Ime testbench-a: <ime_bloka>_tb
module alarm_pojas_tb;
    // 2. Signali: po jedan za svaki port modula, iste sirine kao port
    logic kontakt, vozac, pojas;    // ulazi modula: testbench ih zadaje
    logic alarm;                    // izlaz modula: testbench ga samo cita

    // 3. Modul koji se testira: .port(signal)
    alarm_pojas uut (
        .kontakt(kontakt),
        .vozac(vozac),
        .pojas(pojas),
        .alarm(alarm)
    );

    initial begin
        // talasni oblici za EPWave (ne menja se)
        $dumpfile("dump.vcd");
        $dumpvars;

        // 4. Ispis: novi red svaki put kada se promeni neki od signala
        $monitor("kontakt=%b vozac=%b pojas=%b | alarm=%b", kontakt, vozac, pojas, alarm);

        // 5. Primeri: zadaj ulaze, sacekaj 1 ns, proveri izlaz.
        //    Tri ulaza imaju osam kombinacija, pa se proveravaju sve.
        kontakt = 0; vozac = 0; pojas = 0;
        #1ns;
        assert (alarm === 0) else $error("ocekivano alarm=0");

        kontakt = 0; vozac = 0; pojas = 1;
        #1ns;
        assert (alarm === 0) else $error("ocekivano alarm=0");

        kontakt = 0; vozac = 1; pojas = 0;
        #1ns;
        assert (alarm === 0) else $error("ocekivano alarm=0");

        kontakt = 0; vozac = 1; pojas = 1;
        #1ns;
        assert (alarm === 0) else $error("ocekivano alarm=0");

        kontakt = 1; vozac = 0; pojas = 0;
        #1ns;
        assert (alarm === 0) else $error("ocekivano alarm=0");

        kontakt = 1; vozac = 0; pojas = 1;
        #1ns;
        assert (alarm === 0) else $error("ocekivano alarm=0");

        kontakt = 1; vozac = 1; pojas = 0;
        #1ns;
        assert (alarm === 1) else $error("ocekivano alarm=1");

        kontakt = 1; vozac = 1; pojas = 1;
        #1ns;
        assert (alarm === 0) else $error("ocekivano alarm=0");

        // kraj simulacije (ne menja se)
        $display("Kraj simulacije");
        $finish;
    end
endmodule
