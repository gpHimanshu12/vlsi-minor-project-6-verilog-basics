`timescale 1ns / 1ps

module task6 (
    input  wire A,
    input  wire B,
    input  wire C,
    output wire F
);
    // Continuous assignment for F = ABC + CA
    assign F = (A & B & C) | (C & A);
endmodule
