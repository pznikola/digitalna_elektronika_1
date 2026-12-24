# Odluke

Datum evidentiranja: 2026-10-02T21:25:06.998142+00:00

Korisnikova poruka o početku:

> procitaj PLAN_PREDAVANJA.md.  tvoj posao je da procitas slajdove 07, procitas originalna predavanja 07 i da sredis beleske i prezentacije po planu
> 

Odobrenje rezultata: nema. Prelazak na sledeće: nije odobren.

## Nalog za prolaz kroz sva predavanja, RTL dodaci i odluke o otvorenim pitanjima — 2026-10-10

Korisnikova poruka (puni tekst u `odobrenje_rtl.json`) traži prolaz kroz sva predavanja (tekst prema originalu, dijagrami, RTL primeri); izabrana je puna lista, za 07: s024 i s031. O otvorenim pitanjima: „Za pitanja za koja si siguran da mozes da doneses odluku, imas slobodu da to uradis. Samo napisi mi u finalnom izvestaju gde su ove odluke donete da znam da proverim“.

Po tom ovlašćenju agent je doneo i primenio pet odluka (sve proverljive alatom GHDL ili standardom jezika):

| Slajd | Izvorni zapis | Novi zapis | Dokaz |
|---|---|---|---|
| s006 | „EEPROM – Electrically EPROM“ | „EEPROM – Electrically Erasable Programmable Read-Only Memory“ u dva reda; ASIC red i zagrade pomereni naniže | standardni pun naziv (Microchip); vizuelni pregled slajda |
| s023 | drugi red PORT: `SIGNAL]` | `[SIGNAL]` (dosledne metaoznake opcionog dela) | prvi red istog obrasca; `kodovi/provera_logike.py` broji dve zatvorene oznake |
| s027 | VHDL proces osetljiv na `R, AVALID, BVALID`, čita stare zastavice | proces osetljiv samo na `R`, promenljive `va`/`vb`, zastavice dodeljene na kraju; interfejs i `std_logic_arith` nepromenjeni | GHDL: izvorni kod osciluje u delta ciklusima (`hdl_dokazi.txt`); novi prolazi svih 256 kombinacija (`predlozi/s027_test_predloga.vhd`); `provera_logike.py` proverava obrazac i 256 kombinacija |
| s028 | `A: in BIT:=1`, `B: in BIT` (obe varijante) | `A: in BIT:='1'`, `B: buffer BIT`; dodele, redosled i `after 10 ns` nepromenjeni | GHDL analiza izvornog koda daje greške (`hdl_dokazi.txt`); obe nove varijante prolaze analizu |
| s031 | `Sel = 1` u drugom i trećem zapisu | `Sel = '1'`; treći proces zadržan kao primer nepotpunog opisa, sa oznakom „Zadržava prethodno stanje“ i objašnjenjem u beleškama | BIT literal zahteva apostrofe; bez ELSE grane proces zadržava f (Intel/Quartus poruka o latch-u) |

Pitanja koja ostaju otvorena: 1 (deo: razdvajanje zagrade CPLD/FPGA na s006, autorova klasifikacija) i 5 (s030, formulacija „dodela vrednosti na kraju“, autorova formulacija). Tekst ostalih slajdova upoređen je sa originalom bez potrebnih izmena. Beleške s027 i s031 dopunjene su objašnjenjem primenjenih ispravki. Nalog nije prihvatanje nove verzije.

Dokazi: `poredjenje_dorade_2026-10-10.json`, `poredjenje_a4_2026-10-10.json`, `negativne_provere_rtl.json`, `hdl_dokazi.txt`.

## Odluke korisnika o preostalim pitanjima — 2026-10-11

Korisnikova poruka od 2026-10-11, kao odgovor na spisak šest otvorenih pitanja (1: 05 pitanje 5, s050–s052; 2: 05 pitanje 6, s052; 3: 06 pitanje 7, s019; 4: 07 deo pitanja 1, s006; 5: 07 pitanje 5, s030; 6: 08 P12, s067):

> 1. fix it
> 2. go with your proposition
> 3. fix it
> 4. leave it
> 5. leave it
> 6. go with your proposal

Odlučeno („leave it“): deo pitanja 1 (razdvajanje zagrade CPLD/FPGA na s006) i pitanje 5 (formulacija „dodela vrednosti na kraju“ na s030) ostaju kao u originalu. Slajdovi nisu menjani; potvrde kategorija `tekst` (s006, s030) i `crtezi` (s006) upisane su 2026-10-11 sa zapisom ove odluke. Nema otvorenih pitanja; `check`: PROVERENO. Status `ceka_odobrenje`.

## Ispravka tvrdnje o `always_comb` na s031-rtl01 — 2026-12-24

Na dodatnom slajdu `07-s031-rtl01` i u njegovim beleškama pisalo je da izostanak dodele u `always_comb` ne daje zadržavanje stanja, već upozorenje alata. To je netačno: `always_comb` sam određuje listu osetljivosti, ali izlaz bez dodele zadržava prethodnu vrednost, isto kao u trećem VHDL procesu sa s031.

Provera na primeru `mux_2_1.sv` bez grane `else` (privremena kopija; nastavni izvor nije menjan):

| Alat | Rezultat |
|---|---|
| Icarus Verilog 13.0, `-Wall` | bez poruke o nepotpunoj dodeli; `f_c` ostaje 1 kada `Sel` pređe sa 1 na 0, a `x1 = 0` |
| Verilator 5.045, `--lint-only` | upozorenje `LATCH` |
| Yosys | greška „Latch inferred ... from always_comb process“ |
| `tb_mux_2_1.sv` (Icarus) | odbija izmenjeni opis |

Izmenjeni su samo `slajdovi/s031_rtl01.tex` i `beleske/s031-rtl01.tex`. Otisci ostala 32 slajda i njihovih beležaka nepromenjeni su.
