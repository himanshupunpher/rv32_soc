module instruction_memory (
    input wire [31:0] addr,
    output wire [31:0] instruction
);
    reg [31:0] mem [0:255];
    initial begin
        $readmemh("firmware.hex", mem);
    end

    assign instruction = mem[addr[9:2]];
endmodule