`timescale 1ns/1ps

module testbench;

    logic        clk, rst;
    logic [31:0] x1, x2, x3, x4, x5, x6, x7, mem4;
    int          cycles;
    int          errors;

    riscv_single_cycle dut (
        .clk (clk),
        .rst (rst)
    );

    assign x1   = dut.u_rf.regs[1];
    assign x2   = dut.u_rf.regs[2];
    assign x3   = dut.u_rf.regs[3];
    assign x4   = dut.u_rf.regs[4];
    assign x5   = dut.u_rf.regs[5];
    assign x6   = dut.u_rf.regs[6];
    assign x7   = dut.u_rf.regs[7];
    assign mem4 = dut.u_dmem.ram[1];

    initial begin
        clk = 1'b0;
        forever #5 clk = ~clk;
    end

    task check(input string name, input logic [31:0] actual, input logic [31:0] expected);
        if (actual === expected)
            $display("[OK]   %s = %0d", name, actual);
        else begin
            $display("[HATA] %s = %0d (beklenen %0d)", name, actual, expected);
            errors = errors + 1;
        end
    endtask

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0, testbench);

        cycles = 0;
        errors = 0;
        rst    = 1'b1;
        #12;
        rst    = 1'b0;
        #1;

        while (dut.instr !== 32'd0 && cycles < 100) begin
            $display("t=%0t PC=0x%h instr=%h alu=%0d zero=%b pc_src=%b reg_write=%b mem_write=%b",
                     $time, dut.pc, dut.instr, dut.alu_result, dut.zero,
                     dut.pc_src, dut.reg_write, dut.mem_write);
            @(posedge clk);
            #1;
            cycles = cycles + 1;
        end

        $display("----------------------------------------");
        check("x1", x1, 32'd10);
        check("x2", x2, 32'd6);
        check("x3", x3, 32'd16);
        check("x4", x4, 32'd4);
        check("RAM[4]", mem4, 32'd16);
        check("x5", x5, 32'd16);
        check("x6", x6, 32'd0);
        check("x7", x7, 32'd20);
        check("calisan komut sayisi", cycles, 32'd8);
        $display("----------------------------------------");

        if (errors == 0)
            $display("TUM TESTLER BASARILI");
        else
            $display("%0d TEST HATALI", errors);

        $finish;
    end

endmodule
