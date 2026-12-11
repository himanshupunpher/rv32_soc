module soc_top (
    input wire clk,
    input wire rst_n
);
    wire [31:0] instr_addr;
    wire [31:0] instruction;
    wire [31:0] data_addr;
    wire [31:0] write_data;
    wire [31:0] read_data;
    wire mem_read;
    wire mem_write;
    wire [2:0] funct3;
    
    rv32i_core rv32i(.clk(clk),
                     .rst_n(rst_n),
                     .instruction(instruction),
                     .read_data(read_data),
                     .instr_addr(instr_addr),
                     .data_addr(data_addr),
                     .write_data(write_data),
                     .mem_read(mem_read),
                     .mem_write(mem_write),
                     .funct3(funct3));

    instruction_memory instr_mem(.addr(instr_addr),
                                 .instruction(instruction));

    data_memory data_mem(.clk(clk),
                         .data_addr(data_addr),
                         .write_data(write_data),
                         .mem_read(mem_read),
                         .mem_write(mem_write),
                         .funct3(funct3),
                         .data(read_data));
endmodule