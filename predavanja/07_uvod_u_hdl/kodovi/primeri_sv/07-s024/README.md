# 07-s024 — RTL: potpuni sabirač

Primer prati [slajd](../../../slajdovi/s024_jednobitni_potpuni_sabirac.tex) i [prikaz RTL koda](../../../slajdovi/s024_rtl01.tex).

- [potpuni_sabirac.sv](potpuni_sabirac.sv): dizajn sa oznakama signala kao na slajdu.
- [tb_potpuni_sabirac.sv](tb_potpuni_sabirac.sv): automatske provere i poruka PASS.
- [tb_potpuni_sabirac_bez_provere.sv](tb_potpuni_sabirac_bez_provere.sv): jednostavan niz pobuda i čekanja; menjajte ga za svoje eksperimente. Nema provera ni očekivanih rezultata.

Iz ovog direktorijuma:

```sh
make                           # automatski TB, Verilator
make run_iverilog              # automatski TB, Icarus
make run_student               # studentska pobuda, Verilator
make run_iverilog TOP=tb_potpuni_sabirac_bez_provere
make view_wave TOP=tb_potpuni_sabirac_bez_provere   # opcioni GTKWave
```

Prvenstveno se koristi lokalni Docker image `hdlview-tools:2025.12`. Kada Docker nije dostupan, runner koristi instalirane simulatore; `HDL_LOCAL=1` ih bira izričito. Nije potreban pristup mreži. Rezultati oba testbench-a i oba simulatora imaju zasebne direktorijume u `../../../build/redizajn/systemverilog/07-s024/`. Svaki VCD sadrži i međusignale.

Ulazi x, y, Cin i izlazi s, Cout imaju ista imena kao VHDL primer fulladd. Kašnjenja nisu modelovana.
