`timescale 1ns/1ps

module full_adder (
    input  logic A, B, Cin,
    output logic Sum, Cout
);

    assign Sum  = A ^ B ^ Cin;
    assign Cout = (A & B) | (Cin & (A ^ B));

endmodule


module adder_4bit_rca (
    input  logic [3:0] A, B,
    input  logic       Cin,
    output logic [3:0] Sum,
    output logic       Cout
);

    logic c1, c2, c3;

    full_adder fa0 (
        .A    (A[0]),
        .B    (B[0]),
        .Cin  (Cin),
        .Sum  (Sum[0]),
        .Cout (c1)
    );

    full_adder fa1 (
        .A    (A[1]),
        .B    (B[1]),
        .Cin  (c1),
        .Sum  (Sum[1]),
        .Cout (c2)
    );

    full_adder fa2 (
        .A    (A[2]),
        .B    (B[2]),
        .Cin  (c2),
        .Sum  (Sum[2]),
        .Cout (c3)
    );

    full_adder fa3 (
        .A    (A[3]),
        .B    (B[3]),
        .Cin  (c3),
        .Sum  (Sum[3]),
        .Cout (Cout)
    );

endmodule
