// Alarm za sigurnosni pojas.
module alarm_pojas (
    input  logic kontakt,   // 1: kontakt je ukljucen
    input  logic vozac,     // 1: vozac je na sedistu
    input  logic pojas,     // 1: pojas je vezan
    output logic alarm      // 1: alarm je ukljucen
);
    assign alarm = kontakt & vozac & ~pojas;
endmodule
