// Sablon testbench-a.
//
// Testbench je modul bez portova. On zadaje ulaze modula koji se testira,
// ispisuje vrednosti signala i proverava da li su izlazi ispravni.
//
// Kako se koristi: kopiraj sablon u novi fajl <ime_bloka>_tb.sv i promeni
// delove 1-5. Ovde je kao primer testiran potpuni sabirac full_adder.

// vremenska jedinica / preciznost (ne menja se)
`timescale 1ns/100ps

// 1. Ime testbench-a: <ime_bloka>_tb
module tb_sablon;
    // 2. Signali: po jedan za svaki port modula, iste sirine kao port
    logic a, b, cin;        // ulazi modula: testbench ih zadaje
    logic sum, cout;        // izlazi modula: testbench ih samo cita

    // 3. Modul koji se testira: .port(signal)
    full_adder uut (
        .a(a),
        .b(b),
        .cin(cin),
        .sum(sum),
        .cout(cout)
    );

    initial begin
        // talasni oblici za EPWave (ne menja se)
        $dumpfile("dump.vcd");
        $dumpvars;

        // 4. Ispis: $monitor se pise samo jednom, a ispisuje novi red
        //    svaki put kada se promeni neki od navedenih signala.
        //    %b ispisuje signal binarno, a %0d decimalno.
        $monitor("a=%b b=%b cin=%b | sum=%b cout=%b", a, b, cin, sum, cout);

        // 5. Primeri: zadaj ulaze, sacekaj 1 ns, proveri izlaze.
        //    Ako uslov u assert nije ispunjen, $error ispisuje poruku.
        //    Ako jeste, ne ispisuje se nista.
        a = 0; b = 0; cin = 0;
        #1ns;
        assert (sum === 0 && cout === 0) else $error("ocekivano sum=0 cout=0");

        a = 1; b = 1; cin = 0;
        #1ns;
        assert (sum === 0 && cout === 1) else $error("ocekivano sum=0 cout=1");

        // ... dodaj ostale primere na isti nacin ...

        // kraj simulacije (ne menja se)
        $display("Kraj simulacije");
        $finish;
    end
endmodule
