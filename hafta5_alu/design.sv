`timescale 1ns/1ps

module alu (
    input  logic [3:0] a, b,
    input  logic [1:0] select,
    output logic [3:0] cikis
);

    always_comb begin
        case (select)
            2'b00:   cikis = a + b;
            2'b01:   cikis = a - b;
            2'b10:   cikis = a & b;
            2'b11:   cikis = a | b;
            default: cikis = 4'b0000;
        endcase
    end

endmodule
