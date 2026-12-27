`timescale 1ns/1ps

module testbench;

    logic [3:0] A, B, Sum;
    logic       Cin, Cout;
    logic [4:0] expected;
    int         errors;

    adder_4bit_rca dut (
        .A    (A),
        .B    (B),
        .Cin  (Cin),
        .Sum  (Sum),
        .Cout (Cout)
    );

    task check(input logic [3:0] a, input logic [3:0] b, input logic cin);
        A   = a;
        B   = b;
        Cin = cin;
        expected = a + b + cin;
        #10;
        if ({Cout, Sum} === expected)
            $display("[OK]   t=%0t | %b + %b + %b = Cout:%b Sum:%b | %0d + %0d + %0d = %0d",
                     $time, A, B, Cin, Cout, Sum, A, B, Cin, {Cout, Sum});
        else begin
            $display("[HATA] t=%0t | %b + %b + %b = Cout:%b Sum:%b (beklenen %b)",
                     $time, A, B, Cin, Cout, Sum, expected);
            errors = errors + 1;
        end
    endtask

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0, testbench);
        $timeformat(-9, 0, " ns", 0);

        errors = 0;

        $display("1) Secilmis ornekler");
        check(4'd0,  4'd0,  1'b0);
        check(4'd5,  4'd3,  1'b0);
        check(4'd9,  4'd6,  1'b0);
        check(4'd9,  4'd6,  1'b1);
        check(4'd15, 4'd1,  1'b0);
        check(4'd12, 4'd7,  1'b0);
        check(4'd15, 4'd15, 1'b1);

        $dumpoff;

        $display("2) Olasi butun girisler (16 x 16 x 2 = 512)");
        for (int i = 0; i < 512; i++) begin
            {A, B, Cin} = i[8:0];
            expected = A + B + Cin;
            #1;
            if ({Cout, Sum} !== expected) begin
                $display("[HATA] %0d + %0d + %0d = %0d (beklenen %0d)",
                         A, B, Cin, {Cout, Sum}, expected);
                errors = errors + 1;
            end
        end
        $display("512 kombinasyon denendi");

        if (errors == 0)
            $display("TUM TESTLER BASARILI");
        else
            $display("%0d TEST HATALI", errors);

        $finish;
    end

endmodule
