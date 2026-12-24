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
