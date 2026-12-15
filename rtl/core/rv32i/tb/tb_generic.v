`timescale 1ns/1ps

module tb_generic;
    reg clk = 0;
    reg reset_n = 0;
    integer fd, reg_addr, status;
    integer pass_count = 0;
    integer fail_count = 0;
    reg [31:0] expected;
    string expected_file;

    soc_top dut (.clk(clk), .rst_n(reset_n));
    always #10 clk = ~clk;

    task check_register;
        input [4:0] addr;
        input [31:0] expected_value;
        reg [31:0] actual;
        begin
            actual = dut.rv32i.rg_file.registers[addr];
            if (actual === expected_value) begin
                pass_count = pass_count + 1;
                $display("PASS: x%0d Expected=%08h Actual=%08h", addr, expected_value, actual);
            end else begin
                fail_count = fail_count + 1;
                $display("FAIL: x%0d Expected=%08h Actual=%08h", addr, expected_value, actual);
            end
        end
    endtask

    initial begin
        if (!$value$plusargs("EXPECTED=%s", expected_file))
            $fatal(1, "Pass +EXPECTED=<register expectation file>");
        fd = $fopen(expected_file, "r");
        if (fd == 0)
            $fatal(1, "Unable to open expectations: %s", expected_file);

        #41;
        reset_n = 1;
        repeat (40) @(negedge clk);

        while (!$feof(fd)) begin
            status = $fscanf(fd, "%d %h", reg_addr, expected);
            if (status == 2) begin
                if (reg_addr < 0 || reg_addr > 31)
                    $fatal(1, "Invalid register number: %0d", reg_addr);
                check_register(reg_addr[4:0], expected);
            end else if (status == 1 || !$feof(fd)) begin
                $fatal(1, "Invalid expected file format");
            end
        end
        $fclose(fd);
        $display("Total checks: %0d | Passed: %0d | Failed: %0d",
                 pass_count + fail_count, pass_count, fail_count);
        if (pass_count + fail_count == 0)
            $fatal(1, "No checks performed");
        if (fail_count != 0)
            $fatal(1, "Verification failed");
        $finish;
    end
endmodule
