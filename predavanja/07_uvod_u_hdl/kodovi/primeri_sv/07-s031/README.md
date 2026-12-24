# 07-s031 — RTL: MUX 2/1 u tri zapisa

Primer prati [slajd](../../../slajdovi/s031_mux_2_1_tri_procesa.tex) i [prikaz RTL koda](../../../slajdovi/s031_rtl01.tex).

- [mux_2_1.sv](mux_2_1.sv): dizajn sa oznakama signala kao na slajdu.
- [tb_mux_2_1.sv](tb_mux_2_1.sv): automatske provere i poruka PASS.
- [tb_mux_2_1_bez_provere.sv](tb_mux_2_1_bez_provere.sv): jednostavan niz pobuda i čekanja; menjajte ga za svoje eksperimente. Nema provera ni očekivanih rezultata.

Iz ovog direktorijuma:

```sh
make                           # automatski TB, Verilator
make run_iverilog              # automatski TB, Icarus
make run_student               # studentska pobuda, Verilator
make run_iverilog TOP=tb_mux_2_1_bez_provere
make view_wave TOP=tb_mux_2_1_bez_provere   # opcioni GTKWave
```

Prvenstveno se koristi lokalni Docker image `hdlview-tools:2025.12`. Kada Docker nije dostupan, runner koristi instalirane simulatore; `HDL_LOCAL=1` ih bira izričito. Nije potreban pristup mreži. Rezultati oba testbench-a i oba simulatora imaju zasebne direktorijume u `../../../build/redizajn/systemverilog/07-s031/`. Svaki VCD sadrži i međusignale.

Ulazi Sel, x1, x2; izlazi f_a, f_b, f_c su tri ekvivalentna opisa istog multipleksera (konkurentna dodela, podrazumevana vrednost pa uslov, potpun if/else). Kašnjenja nisu modelovana.
