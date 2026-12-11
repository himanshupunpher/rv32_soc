`timescale 1ns/1ps

module tb_mux2;

    reg  [31:0] d0;
    reg  [31:0] d1;
    reg         sel;

    wire [31:0] y;

    // DUT
    mux2 #(.WIDTH(32)) dut (
        .d0(d0),
        .d1(d1),
        .sel(sel),
        .y(y)
    );

    initial begin

        $dumpfile("tb_mux2.vcd");
        $dumpvars(0, tb_mux2);

        d0  = 32'hAAAAAAAA;
        d1  = 32'h55555555;
        sel = 0;

        #10;

        if (y !== d0)
            $display("FAIL: sel=0");
        else
            $display("PASS: sel=0");

        sel = 1;

        #10;

        if (y !== d1)
            $display("FAIL: sel=1");
        else
            $display("PASS: sel=1");

        $display("MUX2 TEST COMPLETED");

        $finish;

    end

endmodule
