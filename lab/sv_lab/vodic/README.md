# SystemVerilog za kombinaciona kola: kratak vodič

Vodič je za laboratorijske vežbe iz Digitalne elektronike 1. Sadrži samo ono što je potrebno za opis
**kombinacionih** kola. Prvi put ga treba pročitati redom, a posle služi kao podsetnik: u
[tabeli iz odeljka 4](#4-hoću-da-opišem) treba naći kolo i odatle preuzeti oblik koda.

Skraćena verzija na dve strane, za štampu: **[DE1-sv-podsetnik.pdf](DE1-sv-podsetnik.pdf)**.

Rad u aplikaciji *EDA Playground* (fajlovi, `testbench.sv`, talasni oblici u *EPWave*-u) opisan je u
[uputstvu za prvu vežbu](../lab_1_pt1/DE1-lab1-uputstvo-deo1.pdf). *Testbench* je poseban modul koji zadaje ulaze kola
i proverava izlaze; ovaj vodič govori o samom kolu.

1. [Kod opisuje kolo, a ne program](#1-kod-opisuje-kolo-a-ne-program)
2. [Od čega se sastoji modul](#2-od-čega-se-sastoji-modul)
3. [Vektori i konstante](#3-vektori-i-konstante)
4. [Hoću da opišem...](#4-hoću-da-opišem)
5. [Operatori](#5-operatori)
6. [Pravila pisanja](#6-pravila-pisanja)
7. [Šta znači ova poruka?](#7-šta-znači-ova-poruka)
8. [Kod sa interneta](#8-kod-sa-interneta)
9. [Pre pokretanja](#9-pre-pokretanja)
10. [Vežbanje](#10-vežbanje)

## 1. Kod opisuje kolo, a ne program

Program je spisak naredbi koje se izvršavaju jedna za drugom. SystemVerilog modul je **opis šeme**: svaki red
opisuje deo kola koji stalno postoji i stalno radi.

![Mreža logičkih kola sa signalima a, b, c, d, c_n, p1, p2 i y](slike/mreza_gejtova.svg)

<!-- kod: primeri/mreza_gejtova.sv -->
```systemverilog
// Mreza logickih kola: y = a*b + c'*d
module mreza_gejtova (
    input  logic a,
    input  logic b,
    input  logic c,
    input  logic d,
    output logic y
);
    logic c_n, p1, p2;      // zice izmedju kola

    assign c_n = ~c;        // invertor
    assign p1  = a & b;     // prvo I kolo
    assign p2  = c_n & d;   // drugo I kolo
    assign y   = p1 | p2;   // ILI kolo
endmodule
```

- `assign y = p1 | p2;` ne znači „sada izračunaj `y`“, već „`y` je izlaz ILI kola sa ulazima `p1` i `p2`“. Čim se
  promeni neki ulaz, izlaz se ponovo određuje.
- Sva četiri kola rade **istovremeno**, pa redosled `assign` redova nije bitan. Ako se redovi ispremeštaju, kolo
  ostaje isto.
- Signal je žica, a ne promenljiva: ne može prvo da ima jednu, a zatim drugu vrednost za iste ulaze.

**Kako se piše modul:**

1. Nacrtati blok šemu.
2. Dati ime svakom ulazu, izlazu i svakoj žici između blokova.
3. Svaku žicu deklarisati, a svaki blok opisati pomoću oblika iz odeljka 4.

Ako kolo ne može da se nacrta, ne može ni da se opiše.

## 2. Od čega se sastoji modul

Modul iz odeljka 1 ima sledeće delove:

| Deo | Šta je to |
|---|---|
| `module mreza_gejtova (` ... `endmodule` | Ime modula. Fajl se zove isto: `mreza_gejtova.sv`. |
| `input logic a,` | Ulaz. Portovi se odvajaju zarezom, a **posle poslednjeg nema zareza**. |
| `output logic y` | Izlaz. Sme da se koristi i unutar modula, kao svaki drugi signal. |
| `input logic [7:0] a,` | Ulaz od 8 bita (nema ga u ovom primeru, vidi [odeljak 3](#3-vektori-i-konstante)). |
| `logic c_n, p1, p2;` | Međusignali, tj. žice unutar modula. Svaka mora da bude deklarisana. Vrednost se dodeljuje posebno: `logic c_n = ~c;` **ne opisuje invertor**, a simulator to ne prijavljuje. |
| `assign ...;` | Telo modula: opis kola. U istom modulu može da bude više `assign` redova, blokova `always_comb` i instanci. |
| `// ...` | Komentar do kraja reda. |

Za sve signale se koristi tip `logic`. Mala i velika slova se razlikuju: `Sum` i `sum` su dva različita signala.

U simulaciji signal, osim `0` i `1`, može da ima i vrednost `x` (nepoznato) ili `z` (nije povezan ni na šta). U
kombinacionim kolima iz ovih vežbi `x` ili `z` na izlazu skoro uvek znači da nešto nije povezano ili nema zadatu
vrednost. Obrnuto ne važi: nepovezan ulaz može da da i običnu nulu, jer `if` tada ide u `else`, a `case` u `default`. Zato
treba pročitati i upozorenja.

## 3. Vektori i konstante

`logic [7:0] a;` je signal od 8 bita. Bit najveće težine je `a[7]`, a najmanje `a[0]`. Brojevi su neoznačeni:
`a` ima vrednosti od 0 do 255.

| Zapis | Značenje |
|---|---|
| `a[3]` | jedan bit |
| `a[7:4]` | četiri bita, od `a[7]` do `a[4]` |
| `{a, b}` | spajanje: `a` daje bite veće težine |
| `{4{c}}` | isto što i `{c, c, c, c}` |

Konstanta se piše kao **širina'osnova vrednost**, gde je osnova `b` (binarno), `d` (decimalno) ili `h`
(heksadecimalno):

| Zapis | Biti | Napomena |
|---|---|---|
| `4'b1010` | `1010` | binarno |
| `8'd200` | `11001000` | decimalno |
| `8'hC8` | `11001000` | heksadecimalno |
| `8'b1100_1000` | `11001000` | `_` služi samo za čitljivost |
| `1010` | | **pogrešno za binarni broj**: ovo je decimalno hiljadu deset |

## 4. Hoću da opišem...

| Kolo | Oblik | Primer |
|---|---|---|
| [mrežu logičkih kola](#41-mreža-logičkih-kola-assign) | `assign` | [`mreza_gejtova.sv`](primeri/mreza_gejtova.sv) |
| [multiplekser 2/1](#42-multiplekser-21) | `? :` | [`mux_2_1.sv`](primeri/mux_2_1.sv) |
| [funkcionalnu tabelu, dekoder, veći multiplekser](#43-funkcionalna-tabela-always_comb-i-case) | `always_comb` i `case` | [`mux_4_1.sv`](primeri/mux_4_1.sv), [`dekoder_2_4.sv`](primeri/dekoder_2_4.sv) |
| [prioritet](#44-prioritet-if-i-else-if) | `if` i `else if` | [`koder_prioriteta.sv`](primeri/koder_prioriteta.sv) |
| [blok od manjih blokova](#45-blok-od-manjih-blokova-instanciranje) | instanciranje | [`dekoder_3_8.sv`](primeri/dekoder_3_8.sv), [`najvisi_prioritet.sv`](primeri/najvisi_prioritet.sv) |
| [poređenje i sabiranje](#46-poređenje-i-aritmetika) | `<`, `==`, `+` | [`termostat.sv`](primeri/termostat.sv), [`prosek_8.sv`](primeri/prosek_8.sv) |
| [isti blok više puta](#47-dodatak-isti-blok-više-puta-for) | `for` | [`izbor_po_bitu.sv`](primeri/izbor_po_bitu.sv) |

Uz svaki primer postoji i testbench `<ime>_tb.sv`, pa primer može odmah da se pokrene u *EDA Playground*-u: oba
fajla prekopirati u projekat i uključiti ih u `testbench.sv`. Blokovi sastavljeni od manjih traže i
njihove fajlove: `dekoder_3_8` traži `dekoder_2_4.sv`, `najvisi_prioritet` traži `koder_prioriteta.sv` i
`dekoder_2_4.sv`, a `izbor_po_bitu` traži [`mux_1bit.sv`](primeri/mux_1bit.sv).

### 4.1. Mreža logičkih kola: `assign`

Operatori su `~` (NE), `&` (I), `|` (ILI) i `^` (EKSILI). Ista mreža iz odeljka 1 može da se napiše i u jednom
redu:

<!-- isto: mreza_gejtova -->
```systemverilog
    assign y = (a & b) | (~c & d);
```

**Pazi:** dugačak izraz podeliti na međusignale, kao u odeljku 1: lakše se čita, a svaki
međusignal se vidi u *EPWave*-u.

### 4.2. Multiplekser 2/1

Koristi se operator `? :`, u obliku `uslov ? vrednost_za_1 : vrednost_za_0`. Ceo modul, sa podacima od 8 bita:

<!-- kod: primeri/mux_2_1.sv -->
```systemverilog
module mux_2_1 (
    input  logic [7:0] d0,
    input  logic [7:0] d1,
    input  logic       sel,     // 1: bira d1
    output logic [7:0] y
);
    assign y = sel ? d1 : d0;
endmodule
```

**Pazi:** redosled! Prvo se piše vrednost za `sel = 1`, a zatim za `sel = 0`. Za više od dva ulaza koristiti
`case`.

### 4.3. Funkcionalna tabela: `always_comb` i `case`

Naredbe `case` i `if` pišu se **samo unutar bloka `always_comb`**. Svaki red naredbe `case` je jedan red funkcionalne
tabele. Multiplekser 4/1:

<!-- kod: primeri/mux_4_1.sv -->
```systemverilog
    always_comb begin
        case (sel)
            2'b00:   y = d[0];
            2'b01:   y = d[1];
            2'b10:   y = d[2];
            2'b11:   y = d[3];
            default: y = 1'b0;
        endcase
    end
```

Dekoder 2/4 sa dozvolom rada `en`:

<!-- kod: primeri/dekoder_2_4.sv -->
```systemverilog
    always_comb begin
        y = 4'b0000;            // pocetna vrednost
        if (en) begin
            case (a)
                2'b00:   y = 4'b0001;
                2'b01:   y = 4'b0010;
                2'b10:   y = 4'b0100;
                2'b11:   y = 4'b1000;
                default: y = 4'b0000;
            endcase
        end
    end
```

Unutar `always_comb` naredbe se čitaju odozgo nadole i **važi poslednja dodela**. Zato početna vrednost `4'b0000`
ostaje samo ako je nijedan sledeći red ne promeni. Ceo blok i dalje opisuje jedno kombinaciono kolo.

**Pazi:**
- svaki izlaz mora da dobije vrednost za **svaku** kombinaciju ulaza: zadati početnu vrednost ili napisati sve
  grane, i uvek napisati `default` ([pravilo 1](#obavezna-pravila));
- unutar `always_comb` se piše samo `y = ...;`, bez reči `assign`;
- ako jedan red naredbe `case` ima dve dodele, staviti ih između `begin` i `end`;
- signal koji dobija vrednost u `always_comb` ne sme da je dobije nigde drugde.

### 4.4. Prioritet: `if` i `else if`

Uslovi se proveravaju redom i važi **prvi koji je tačan**. To je upravo koder prioriteta:

<!-- kod: primeri/koder_prioriteta.sv -->
```systemverilog
    assign gs = |i;             // ILI svih ulaza

    always_comb begin
        y = 2'd0;               // pocetna vrednost
        if (i[3]) begin
            y = 2'd3;
        end else if (i[2]) begin
            y = 2'd2;
        end else if (i[1]) begin
            y = 2'd1;
        end
    end
```

Izlaz `gs` je 1 kada je aktivan bar jedan ulaz: `|i` je ILI kolo na čijem su ulazu svi biti signala `i`
([odeljak 5](#5-operatori)).

**Pazi:** ako su sve mogućnosti ravnopravne (izbor prema vrednosti jednog signala), bolji je `case`.

### 4.5. Blok od manjih blokova: instanciranje

Gotov modul se u drugi modul ugrađuje kao čip na šemi. Dekoder 3/8 od dva dekodera 2/4:

![Dekoder 3/8 sastavljen od dekodera donji i gornji i jednog invertora](slike/dekoder_3_8.svg)

<!-- kod: primeri/dekoder_3_8.sv -->
```systemverilog
    logic a2_n;

    assign a2_n = ~a[2];

    dekoder_2_4 donji (         // radi za a = 0..3
        .en(a2_n),
        .a(a[1:0]),
        .y(y[3:0])
    );

    dekoder_2_4 gornji (        // radi za a = 4..7
        .en(a[2]),
        .a(a[1:0]),
        .y(y[7:4])
    );
```

- `dekoder_2_4` je ime modula, a `donji` i `gornji` su imena dva primerka tog modula (instance).
- `.en(a2_n)` znači: na port `en` tog primerka povezana je žica `a2_n`. **Ispred zagrade je ime porta, a u
  zagradi signal iz ovog modula** ili konstanta, npr. `.en(1'b1)`.

**Veza između dve instance** je međusignal koji stoji u obe: izlaz jedne i ulaz druge. Mora da bude deklarisan i da ima
istu širinu kao port. Sledeći blok od četiri zahteva propušta samo onaj najvišeg prioriteta: koder daje njegov redni
broj, a dekoder uključuje taj izlaz.

<!-- kod: primeri/najvisi_prioritet.sv -->
```systemverilog
    logic [1:0] broj;           // iste sirine kao port y kodera
    logic       ima;

    koder_prioriteta koder   (.i(zahtev), .y(broj), .gs(ima));
    dekoder_2_4      dekoder (.en(ima), .a(broj), .y(dozvola));
```

**Pazi:**
- povezivati uvek po imenu, a svaki ulaz mora da bude povezan;
- izlaz koji nije potreban ostaviti prazan, npr. `.gs()`;
- u `testbench.sv` uključiti i fajlove svih manjih blokova, a testbench na kraju. Znak ispred `include` nije običan
  apostrof, pa je najsigurnije prekopirati red:

<!-- include: primeri -->
```systemverilog
`include "dekoder_2_4.sv"
`include "dekoder_3_8.sv"
`include "dekoder_3_8_tb.sv"
```

### 4.6. Poređenje i aritmetika

Rezultat poređenja je jedan bit, pa može odmah da se dodeli izlazu:

<!-- kod: primeri/termostat.sv -->
```systemverilog
    assign grejanje  = (temp < 8'd18);
    assign hladjenje = (temp > 8'd26);
```

Kod sabiranja je najvažnija **širina rezultata**. Zbir dva 8-bitna broja može da bude do 510, a za to je potrebno 9
bita. Srednja vrednost dva broja:

<!-- par: prosek -->
```systemverilog
// NE: zbir se racuna u 8 bita, pa za a = 200 i b = 100 izlaz je 22
assign prosek = (a + b) >> 1;

// DA: zbir ima 9 bita, pa je izlaz 150
logic [8:0] zbir;
assign zbir   = {1'b0, a} + {1'b0, b};
assign prosek = zbir[8:1];      // deljenje sa 2
```

Presudno je da `zbir` ima 9 bita. Dodate nule (`1'b0`) samo čine da sve širine budu vidljive i jednake. Kod oduzimanja
rezultat nikada nije negativan: `3 - 7` u 8 bita daje 252.

**Pazi:** kada zadatak traži opis na **strukturnom nivou** (instanciranjem modula), operatori `+` i `<` nisu zamena
za to.

### 4.7. Dodatak: isti blok više puta (`for`)

Kada je potrebno mnogo istih blokova, umesto da se svaka instanca piše posebno, može da se napiše jedna u petlji:

<!-- kod: primeri/izbor_po_bitu.sv -->
```systemverilog
    for (genvar k = 0; k < 8; k++) begin : bit_k
        mux_1bit mux (
            .d0(a[k]),
            .d1(b[k]),
            .sel(sel[k]),
            .y(y[k])
        );
    end
```

Za svaki bit posebno, `sel[k]` bira `a[k]` ili `b[k]`. Petlja ne ponavlja radnju u vremenu, već **postavlja osam kola na šemu**, po jedno za svako `k`. Reč `genvar` i
ime bloka posle `begin :` (ovde `bit_k`) treba uvek napisati. Ispravno je i napisati svih osam instanci bez petlje.

## 5. Operatori

Rezultati su za `a = 4'b1100` (12) i `b = 4'b1010` (10).

| Grupa | Operator | Kolo | Primer | Rezultat |
|---|---|---|---|---|
| **bitski**: isto kolo za svaki par bita | `~` | NE | `~a` | `0011` |
| | `&` | I | `a & b` | `1000` |
| | `\|` | ILI | `a \| b` | `1110` |
| | `^` | EKSILI | `a ^ b` | `0110` |
| **redukcioni**: jedno kolo sa svim bitima signala na ulazu | `&` | I | `&a` | `0` |
| | `\|` | ILI | `\|a` | `1` |
| | `^` | EKSILI (parnost) | `^a` | `0` |
| **logički**: za uslove, rezultat je 1 bit | `!` | nije | `!a` | `0` |
| | `&&` | i | `a && b` | `1` |
| | `\|\|` | ili | `a \|\| b` | `1` |
| **poređenje**: rezultat je 1 bit | `==` `!=` | jednako, različito | `a == b` | `0` |
| | `<` `<=` | manje, manje ili jednako | `a < b` | `0` |
| | `>` `>=` | veće, veće ili jednako | `a > b` | `1` |
| **aritmetički** | `+` | sabirač | `a + b` u 4 bita | `0110` |
| | | | `a + b` u 5 bita | `10110` |
| | `-` | oduzimač | `a - b` | `0010` |
| **pomeranje**: prazna mesta se popunjavaju nulama | `<<` | ulevo | `a << 1` u 4 bita | `1000` |
| | `>>` | udesno | `a >> 1` | `0110` |
| **izbor** | `? :` | multiplekser | `a[3] ? a : b` | `1100` |
| **spajanje** | `{ }` | samo žice | `{a, b}` | `11001010` |

**Četiri česte zamke:**

1. `&` i `&&` nisu isto. Za signale od više bita `a & b` je `1000`, a `a && b` je `1`. Za logička kola se koriste
   `~ & | ^`, a za uslove u `if` i `? :` koriste se `! && ||`.
2. `==` ima prednost nad `&`, `|` i `^`: `a & b == b` znači `a & (b == b)`. Zato uvek pisati zagrade: `(a & b) == b`.
3. `<=` u izrazu znači „manje ili jednako“, a ne dodelu.
4. `===` se koristi samo u testbench-u, jer poredi i vrednosti `x` i `z`.

## 6. Pravila pisanja

### Obavezna pravila

Bez njih kolo ne radi, ili greška lako ostane neprimećena.

**1. U `always_comb` svaki izlaz dobija vrednost za svaku kombinaciju ulaza.** U suprotnom izlaz pamti staru
vrednost: umesto kombinacionog kola dobija se memorijski element (latch, leč). **Simulator to ne prijavljuje.**

<!-- par: lec -->
```systemverilog
// NE: za en = 0 nije receno koliko je y, pa y pamti staru vrednost
always_comb begin
    if (en) begin
        y = d;
    end
end

// DA: pocetna vrednost vazi kada je nista ne promeni
always_comb begin
    y = 1'b0;
    if (en) begin
        y = d;
    end
end
```

**2. Svaki signal ima tačno jedan izvor:** jedan `assign`, ili jedan blok `always_comb`, ili izlaz jedne instance
(kod vektora to važi za svaki bit). Dva izvora su isto što i dva izlaza spojena na istu žicu na šemi.

<!-- par: izvor -->
```systemverilog
// NE: dva izlaza na istoj zici
assign y = a & b;
assign y = c;

// DA: jedan izvor, a oba uslova su u istom izrazu
assign y = (a & b) | c;
```

**3. Signal ne zavisi od samog sebe,** ni direktno ni preko drugih signala. Kod vektora to važi za svaki bit posebno:
`c[1]` sme da zavisi od `c[0]`.

<!-- par: petlja -->
```systemverilog
// NE: u programu bi ovo bilo sabiranje, a ovde je izlaz vezan na sopstveni ulaz
assign zbir = zbir + a;

// DA: svaki medjurezultat ima svoj signal
assign zbir_ab  = a + b;
assign zbir_abc = zbir_ab + c;
```

**4. Moduli se povezuju po imenu, i svaki ulaz je povezan.** Zato imena blokova, ulaza i izlaza moraju da budu tačno ona
iz zadatka.

<!-- par: veze -->
```systemverilog
// NE: veze zavise od redosleda portova, pa se greska lako previdi
dekoder_2_4 donji (a2_n, a[1:0], y[3:0]);

// DA: vidi se sta je povezano sa cim
dekoder_2_4 donji (.en(a2_n), .a(a[1:0]), .y(y[3:0]));
```

**5. Širine sa obe strane se slažu, a konstanta koja se dodeljuje, sabira ili poredi ima širinu i osnovu.**

<!-- par: konstanta -->
```systemverilog
// NE: decimalni broj 1010, od koga u 4 bita ostaje 0010
assign y = 1010;

// DA
assign y = 4'b1010;
```

**6. U modulu se koriste samo `assign`, `always_comb` i instance drugih modula** (i `for` iz odeljka 4.7). Naredbe `initial`, `#1ns` i
`$display` pripadaju samo testbench-u.

### Preporuke

Kolo radi i bez njih, ali se kod mnogo lakše čita i ispravlja.

- Ime govori šta signal znači: `grejanje`, a ne `x1`.
- Komplement i signal aktivan na niskom nivou imaju nastavak `_n`: `c_n`, `en_n`.
- Prvo probati sa `assign`, a `always_comb` koristiti kada su potrebni `case` ili `if`.
- Uz `if` i `else` uvek pisati `begin` i `end`, i kada je unutra samo jedan red.
- Jedan modul je u jednom fajlu, a svaki port u svom redu.
- Uvlačiti za 4 razmaka i poravnati slične redove.
- Komentar objašnjava **zašto**, a ne ponavlja kod.

<!-- par: citljivost -->
```systemverilog
// NE
assign x1=(~s&a)|(s&b);

// DA: isto kolo, a odmah se vidi da je multiplekser
assign izlaz = sel ? b : a;
```

## 7. Šta znači ova poruka?

Ispred poruke stoje fajl i broj reda, npr. `./mux_2_1.sv:9: syntax error`. Uvek krenuti od **prve** poruke, jer su
ostale često samo njena posledica. Za `syntax error` pogledati i **red iznad** navedenog.

| Poruka sadrži | Najčešći uzrok | Šta uraditi |
|---|---|---|
| `syntax error` | nedostaje `;`, zarez, `begin`, `end`, `endcase` ili zagrada, ili postoji zarez posle poslednje veze | dopuniti, obično u redu iznad. Ako odmah sledi `Invalid module instantiation`, gledati sledeći red tabele |
| `Invalid module instantiation` | `case`, `if` ili dodela van `always_comb`; instanca bez imena; nedostaje `;` posle instance ili zarez između veza | dodati ono što nedostaje: `always_comb`, `assign`, ime instance, `;` ili zarez |
| `Superfluous comma in port declaration list` | zarez posle poslednjeg porta | obrisati zarez |
| `Cannot evaluate genvar conditional expression`, `Unable to bind parameter` | `if` van bloka `always_comb`, a u njemu `assign` | staviti `if` u `always_comb`, bez reči `assign` |
| `Include file ... not found` | pogrešno ime fajla u `` `include `` | proveriti ime, uključujući `.sv` |
| `Unknown module type` | fajl tog modula nije uključen u `testbench.sv`, ili je ime modula pogrešno | dodati `` `include `` red |
| `has already been declared in this scope` | isto ime je upotrebljeno dva puta: dve instance, dva signala ili dva puta uključen fajl | promeniti ime ili obrisati višak |
| `is not a port of` | ime porta u instanci nije isto kao u modulu | prepisati tačno ime |
| `Unable to bind wire/reg/memory`, `is not defined in this context`, `Could not find variable` | signal nije deklarisan ili je ime pogrešno napisano | deklarisati ga ili ispraviti ime |
| `cannot have multiple drivers` | dva izvora istog signala | [pravilo 2](#obavezna-pravila) |
| `Unable to assign to unresolved wires` | isti signal dobija vrednost i u `assign` i u `always_comb` | [pravilo 2](#obavezna-pravila) |

**Upozorenja** (`warning`) ne zaustavljaju simulaciju, ali prva tri skoro uvek znače grešku u kolu:

| Upozorenje sadrži | Šta znači |
|---|---|
| `implicit definition of wire` | signal nije deklarisan ili mu je ime pogrešno napisano. Simulator je sam napravio žicu od **jednog bita**: deklarisati signal sa pravom širinom ili ispraviti ime |
| `expects 8 bits, got 4` | širina signala nije ista kao širina porta |
| `dangling input port` | ulaz instance nije povezan |
| `no explicit time unit` | nije greška, može da se zanemari |
| `is not dumpable with VCD` | nije greška, može da se zanemari |
| `sorry: constant selects in always_* processes` | nije greška, može da se zanemari |

**Greške za koje nema poruke.** Simulacija se završi, ali rezultat nije dobar:

| Šta se vidi | Najčešći uzrok |
|---|---|
| ne ispisuje se ništa | testbench nije uključen u `testbench.sv` |
| izlaz zadržava staru vrednost | nedostaje početna vrednost, `else` ili `default` ([pravilo 1](#obavezna-pravila)) |
| izlaz je `x` ili `z` | ulaz nije povezan, ime signala u vezi je pogrešno napisano, signal ili neki njegov bit nigde ne dobija vrednost, zavisi od samog sebe ili je napisano `logic s = ...;` umesto `assign` |
| signal od više bita ima samo vrednosti 0 i 1 | `&&` umesto `&` |
| rezultat je manji nego što treba za 256 (ili drugi stepen broja 2) | zbir nema dovoljno bita |
| poređenje sa konstantom nikada nije tačno | konstanta nema širinu i osnovu |
| važi samo jedna od dve dodele | dva bloka `always_comb` dodeljuju vrednost istom signalu ([pravilo 2](#obavezna-pravila)) |

## 8. Kod sa interneta

Jezik je star i isto kolo može da se napiše na mnogo načina, pa primeri sa interneta često izgledaju drugačije:

| Na internetu | U ovim vežbama |
|---|---|
| `wire`, `reg` | `logic` |
| `always @(*)`, `always @(a, b)` | `always_comb` |
| `always_ff`, `posedge clk`, dodela sa `<=` | ne koristi se: to su sekvencijalna kola |
| `initial`, `#5`, `$display` | samo u testbench-u |
| portovi navedeni dva puta: `module m(a, y); input a; output y;` | jednom, u zaglavlju modula |
| instanca bez imena portova: `mux m1(a, b, s, y);` | povezivanje po imenu |

Ako neki deo koda ne može da se objasni, ne treba ga koristiti.

## 9. Pre pokretanja

- [ ] Ime fajla i ime modula su isti, a imena ulaza i izlaza su kao u zadatku.
- [ ] Svaki međusignal je deklarisan i ima odgovarajuću širinu.
- [ ] Svaki signal ima tačno jedan izvor.
- [ ] U svakom `always_comb` izlazi dobijaju vrednost u svim slučajevima, a svaki `case` ima `default`.
- [ ] Sve instance su povezane po imenu i nijedan ulaz nije izostavljen.
- [ ] U `testbench.sv` su uključeni testbench i **svi** moduli koje koristi.

Testbench se piše na osnovu šablona [`tb_sablon.sv`](../lab_1_pt1/tb_sablon.sv). On nije kolo, pa u njemu smeju da se
koriste `initial`, `#1ns`, `===`, `$monitor` i `$display`. Kada kolo ima malo ulaza, proveriti sve
kombinacije, a inače vrednosti oko granice: za `termostat` su to 17, 18, 26 i 27.

## 10. Vežbanje

Nije obavezno, ali je dobra priprema.

### Pronađi grešku

Četiri modula iz foldera [`nadji_gresku`](nadji_gresku) imaju po **jednu** grešku. Za svaki modul:

1. pročitati u komentaru šta bi modul trebalo da radi i pokušati da se greška nađe samo čitanjem;
2. pokrenuti testbench i pogledati ispis i *EPWave*;
3. ispraviti grešku i ponovo pokrenuti. Kada se ispiše `Kraj simulacije` bez ijednog reda `ERROR`, svi primeri su
   prošli.

| | Modul | Fajlovi za `testbench.sv` |
|---|---|---|
| 1 | [`semafor.sv`](nadji_gresku/semafor.sv) | `semafor.sv`, `semafor_tb.sv` |
| 2 | [`mux_3_1.sv`](nadji_gresku/mux_3_1.sv) | [`mux_2_1.sv`](primeri/mux_2_1.sv) iz foldera `primeri`, `mux_3_1.sv`, `mux_3_1_tb.sv` |
| 3 | [`polozio.sv`](nadji_gresku/polozio.sv) | `polozio.sv`, `polozio_tb.sv` |
| 4 | [`maska.sv`](nadji_gresku/maska.sv) | `maska.sv`, `maska_tb.sv` |

<details>
<summary>Rešenje 1: <code>semafor</code></summary>

Za `stanje = 3` naredba `case` nema red, pa `svetla` pamti prethodnu vrednost i zeleno ostaje uključeno. Nema nikakve
poruke, jer je kod po pravilima jezika ispravan. Dodati red:

<!-- resenje: semafor -->
```systemverilog
            default: svetla = 3'b000;
```
</details>

<details>
<summary>Rešenje 2: <code>mux_3_1</code></summary>

Žica se zove `izbor01`, a u drugoj instanci je napisano `izbor_01`. Simulator to samo javlja kao upozorenje
`implicit definition of wire 'izbor_01'`, uz upozorenje o širini, jer nova žica ima samo jedan bit. Kada treba da se
izabere `d0` ili `d1`, u ispisu stoji `Z`: veliko slovo znači da je samo deo bita `z`. Ispraviti vezu:

<!-- resenje: mux_3_1 -->
```systemverilog
        .d0(izbor01),
```
</details>

<details>
<summary>Rešenje 3: <code>polozio</code></summary>

Zbir može da bude do 200, a `zbir` ima 7 bita (do 127). Za 70 + 80 = 150 u njemu ostaje 22. Presudno je da `zbir`
ima 8 bita, a ostale širine su usklađene po pravilu 5:

<!-- resenje: polozio -->
```systemverilog
    logic [7:0] zbir;

    assign zbir   = {1'b0, deo1} + {1'b0, deo2};
    assign prolaz = (zbir >= 8'd101);
```
</details>

<details>
<summary>Rešenje 4: <code>maska</code></summary>

`&&` je logički operator i daje samo jedan bit. Za I kolo nad svakim parom bita potreban je `&`:

<!-- resenje: maska -->
```systemverilog
    assign izlaz = podatak & maska_bita;
```
</details>

### Napiši modul

Napisati modul `rezervoar` u fajlu `rezervoar.sv`, za pokazivač nivoa tečnosti:

- ulazi su `ukljucen` (1 bit) i `nivo[1:0]`, a izlazi `led[3:0]` i `alarm`;
- kada je `ukljucen = 1`, za nivo 0 svetli samo `led[0]`, za nivo 1 `led[1:0]`, za nivo 2 `led[2:0]`, a za nivo 3 sve
  četiri diode;
- `alarm` je 1 samo kada je pokazivač uključen, a nivo je 3;
- kada je `ukljucen = 0`, svi izlazi su 0.

Testbench je gotov: [`rezervoar_tb.sv`](napisi_modul/rezervoar_tb.sv). Prvo nacrtati blokove i odlučiti šta je tabela, a šta
logičko kolo.

<details>
<summary>Jedno moguće rešenje</summary>

<!-- resenje: rezervoar -->
```systemverilog
module rezervoar (
    input  logic       ukljucen,
    input  logic [1:0] nivo,
    output logic [3:0] led,
    output logic       alarm
);
    assign alarm = ukljucen & (nivo == 2'd3);

    always_comb begin
        led = 4'b0000;
        if (ukljucen) begin
            case (nivo)
                2'd0:    led = 4'b0001;
                2'd1:    led = 4'b0011;
                2'd2:    led = 4'b0111;
                2'd3:    led = 4'b1111;
                default: led = 4'b0000;
            endcase
        end
    end
endmodule
```
</details>

## Za one koji žele više

- [SystemVerilog](https://pulp-platform.org/docs/efclseminar2026/Lecture1_SystemVerilog.pdf), ETH Zürich (L. Benini,
  F. Gürkaynak, 2026), na engleskom. Slajdovi 4–26 pokrivaju osnove (modul, vektore, operatore i
  `assign`). `always_comb` je na slajdovima 31–33, a `case` na slajdu 40, uz sekvencijalna kola, koja nisu deo ovih
  vežbi.
- [lowRISC Verilog Coding Style Guide](https://github.com/lowRISC/style-guides/blob/master/VerilogCodingStyle.md):
  pravila pisanja iz projekata čipova otvorenog koda, na engleskom.

Oba izvora imenima ulaza i izlaza dodaju nastavke `_i` i `_o`, a uvlače za 2 razmaka umesto 4. To je
stvar dogovora; najvažnije je da se u celom projektu piše na isti način.
