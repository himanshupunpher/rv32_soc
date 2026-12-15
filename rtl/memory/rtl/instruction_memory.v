module instruction_memory (
    input wire [31:0] addr,
    output wire [31:0] instruction
);
    reg [31:0] mem [0:255];
    string firmware_file;
    integer fd;

    initial begin
        if (!$value$plusargs("FIRMWARE=%s", firmware_file))
            firmware_file = "firmware.hex";

        fd = $fopen(firmware_file, "r");
        if (fd == 0)
            $fatal(1, "Unable to open firmware: %s", firmware_file);
        $fclose(fd);

        $display("Loading firmware: %s", firmware_file);
        $readmemh(firmware_file, mem);
    end

    assign instruction = mem[addr[9:2]];
endmodule
