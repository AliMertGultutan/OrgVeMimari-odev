`timescale 1ns/1ps

module testbench;

    logic [7:0] d0, d1, d2, d3, y;
    logic [1:0] sel;
    int         errors;

    mux_4to1_8bit dut (
        .d0  (d0),
        .d1  (d1),
        .d2  (d2),
        .d3  (d3),
        .sel (sel),
        .y   (y)
    );

    task check(input logic [1:0] s, input logic [7:0] expected);
        sel = s;
        #10;
        if (y === expected)
            $display("[OK]   t=%0t | sel=%b | d0=%h d1=%h d2=%h d3=%h | y=%h",
                     $time, sel, d0, d1, d2, d3, y);
        else begin
            $display("[HATA] t=%0t | sel=%b | y=%h (beklenen %h)", $time, sel, y, expected);
            errors = errors + 1;
        end
    endtask

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0, testbench);
        $timeformat(-9, 0, " ns", 0);

        errors = 0;

        $display("1) Her sel degeri dogru girisi seciyor mu?");
        d0 = 8'hA1; d1 = 8'hB2; d2 = 8'hC3; d3 = 8'hD4;
        check(2'b00, 8'hA1);
        check(2'b01, 8'hB2);
        check(2'b10, 8'hC3);
        check(2'b11, 8'hD4);

        $display("2) Girisler degisince secim yine dogru mu?");
        d0 = 8'h00; d1 = 8'hFF; d2 = 8'h0F; d3 = 8'hF0;
        check(2'b11, 8'hF0);
        check(2'b10, 8'h0F);
        check(2'b01, 8'hFF);
        check(2'b00, 8'h00);

        $display("3) Secili giris degisince cikis da degisiyor mu?");
        d0 = 8'h5A;
        check(2'b00, 8'h5A);

        $display("4) Secili olmayan girisler cikisi etkiliyor mu?");
        d1 = 8'h11; d2 = 8'h22; d3 = 8'h33;
        check(2'b00, 8'h5A);

        if (errors == 0)
            $display("TUM TESTLER BASARILI");
        else
            $display("%0d TEST HATALI", errors);

        $finish;
    end

endmodule
