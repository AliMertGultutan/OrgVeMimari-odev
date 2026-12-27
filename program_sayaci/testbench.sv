`timescale 1ns/1ps

module testbench;

    logic       clk, rst, en, jump_en;
    logic [7:0] jump_addr, pc;
    int         errors;

    program_counter dut (
        .clk       (clk),
        .rst       (rst),
        .en        (en),
        .jump_en   (jump_en),
        .jump_addr (jump_addr),
        .pc        (pc)
    );

    initial begin
        clk = 1'b0;
        forever #5 clk = ~clk;
    end

    task check(input logic [7:0] expected, input string aciklama);
        if (pc === expected)
            $display("[OK]   t=%0t | rst=%b en=%b jump_en=%b jump_addr=%0d | pc=%0d | %s",
                     $time, rst, en, jump_en, jump_addr, pc, aciklama);
        else begin
            $display("[HATA] t=%0t | rst=%b en=%b jump_en=%b jump_addr=%0d | pc=%0d (beklenen %0d) | %s",
                     $time, rst, en, jump_en, jump_addr, pc, expected, aciklama);
            errors = errors + 1;
        end
    endtask

    task step(input logic e, input logic j, input logic [7:0] adres,
              input logic [7:0] expected, input string aciklama);
        @(negedge clk);
        en        = e;
        jump_en   = j;
        jump_addr = adres;
        @(posedge clk);
        #1;
        check(expected, aciklama);
    endtask

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0, testbench);
        $timeformat(-9, 0, " ns", 0);

        errors    = 0;
        rst       = 1'b1;
        en        = 1'b1;
        jump_en   = 1'b0;
        jump_addr = 8'd0;
        #7;
        check(8'd0, "reset aktif, saat gelse de pc = 0");
        rst = 1'b0;

        step(1'b1, 1'b0, 8'd0,   8'd1,   "ardisil artis");
        step(1'b1, 1'b0, 8'd0,   8'd2,   "ardisil artis");
        step(1'b1, 1'b0, 8'd0,   8'd3,   "ardisil artis");
        step(1'b0, 1'b0, 8'd0,   8'd3,   "duraklatma, en = 0");
        step(1'b0, 1'b1, 8'd50,  8'd3,   "en = 0 iken atlama yapilmaz");
        step(1'b1, 1'b1, 8'd20,  8'd20,  "atlama, pc = 20");
        step(1'b1, 1'b0, 8'd0,   8'd21,  "yeni adresten artis");
        step(1'b1, 1'b1, 8'd255, 8'd255, "en buyuk adrese atlama");
        step(1'b1, 1'b0, 8'd0,   8'd0,   "tasma, 255 sonrasi 0");
        step(1'b1, 1'b0, 8'd0,   8'd1,   "ardisil artis");

        #1;
        rst = 1'b1;
        #1;
        check(8'd0, "asenkron reset, saat beklenmez");

        if (errors == 0)
            $display("TUM TESTLER BASARILI");
        else
            $display("%0d TEST HATALI", errors);

        #2;
        $finish;
    end

endmodule
