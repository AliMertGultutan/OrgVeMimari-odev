`timescale 1ns/1ps

module testbench;

    logic [3:0] a, b, cikis;
    logic [1:0] select;
    int         errors;

    alu dut (
        .a      (a),
        .b      (b),
        .select (select),
        .cikis  (cikis)
    );

    function logic [3:0] model(input logic [1:0] s, input logic [3:0] x, input logic [3:0] y);
        int         xi, yi, sonuc;
        logic [3:0] bitler;
        xi     = x;
        yi     = y;
        bitler = 4'b0000;
        case (s)
            2'b00: begin
                sonuc  = (xi + yi) % 16;
                bitler = sonuc[3:0];
            end
            2'b01: begin
                sonuc  = (xi - yi + 16) % 16;
                bitler = sonuc[3:0];
            end
            2'b10: begin
                for (int k = 0; k < 4; k++)
                    if (x[k] == 1'b1 && y[k] == 1'b1)
                        bitler[k] = 1'b1;
            end
            default: begin
                for (int k = 0; k < 4; k++)
                    if (x[k] == 1'b1 || y[k] == 1'b1)
                        bitler[k] = 1'b1;
            end
        endcase
        model = bitler;
    endfunction

    task check(input logic [1:0] s, input logic [3:0] x, input logic [3:0] y,
               input logic [3:0] expected, input string islem);
        select = s;
        a      = x;
        b      = y;
        #10;
        if (cikis === expected)
            $display("[OK]   t=%0t | select=%b %s | a=%b (%0d) b=%b (%0d) | cikis=%b (%0d)",
                     $time, select, islem, a, a, b, b, cikis, cikis);
        else begin
            $display("[HATA] t=%0t | select=%b %s | a=%b b=%b | cikis=%b (beklenen %b)",
                     $time, select, islem, a, b, cikis, expected);
            errors = errors + 1;
        end
    endtask

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0, testbench);
        $timeformat(-9, 0, " ns", 0);

        errors = 0;

        $display("1) Dort islem, ayni girisler");
        check(2'b00, 4'd9, 4'd4, 4'b1101, "TOPLAMA");
        check(2'b01, 4'd9, 4'd4, 4'b0101, "CIKARMA");
        check(2'b10, 4'd9, 4'd4, 4'b0000, "AND    ");
        check(2'b11, 4'd9, 4'd4, 4'b1101, "OR     ");

        $display("2) Sinir durumlari");
        check(2'b00, 4'd12, 4'd7,  4'b0011, "TOPLAMA");
        check(2'b01, 4'd3,  4'd5,  4'b1110, "CIKARMA");
        check(2'b01, 4'd10, 4'd10, 4'b0000, "CIKARMA");
        check(2'b10, 4'd14, 4'd11, 4'b1010, "AND    ");
        check(2'b11, 4'd10, 4'd5,  4'b1111, "OR     ");

        $dumpoff;

        $display("3) Olasi butun girisler (4 x 16 x 16 = 1024)");
        for (int i = 0; i < 1024; i++) begin
            {select, a, b} = i[9:0];
            #1;
            if (cikis !== model(select, a, b)) begin
                $display("[HATA] select=%b a=%b b=%b | cikis=%b (beklenen %b)",
                         select, a, b, cikis, model(select, a, b));
                errors = errors + 1;
            end
        end
        $display("1024 kombinasyon denendi");

        if (errors == 0)
            $display("TUM TESTLER BASARILI");
        else
            $display("%0d TEST HATALI", errors);

        $finish;
    end

endmodule
