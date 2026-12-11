
`timescale 1ns/1ps

module tb_smoke;

    reg clk = 0;
    reg reset_n = 0;

    soc_top dut (
        .clk(clk),
        .rst_n(reset_n)
    );

    always #10 clk = ~clk;

    initial begin
        $dumpfile("build/sim/tb_smoke.vcd");
        $dumpvars(0, tb_smoke);

        #40;
        reset_n = 1;

        repeat (6) @(negedge clk);

        $display("x1 = %h", dut.rv32i.rg_file.registers[1]);
        $display("x2 = %h", dut.rv32i.rg_file.registers[2]);
        $display("x3 = %h", dut.rv32i.rg_file.registers[3]);
        $display("x4 = %h", dut.rv32i.rg_file.registers[4]);
        $display("MEM = %h", dut.data_mem.mem[0]);
        $display("PC = %h", dut.instr_addr);

        $finish;
    end

endmodule

