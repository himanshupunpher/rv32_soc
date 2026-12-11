module rv32i_core (
    input wire clk,
    input wire rst_n,
    input wire [31:0] instruction,
    input wire [31:0] read_data,
    output wire [31:0] instr_addr,
    output wire [31:0] data_addr,
    output wire [31:0] write_data,
    output wire mem_read,
    output wire mem_write,
    output wire [2:0] funct3
);
    wire [31:0] pc;
    wire [31:0] pc_plus_4;
    wire [31:0] next_pc;
    wire [4:0] rs1;
    wire [4:0] rs2;
    wire [4:0] rd;

    wire [31:0] rs1_data;
    wire [31:0] rs2_data;
    wire [31:0] immediate;
    wire [31:0] wb_data;

    wire [3:0] alu_sel;
    wire [2:0] imm_sel;
    wire [1:0] wb_sel;
    wire [1:0] pc_sel;

    wire [31:0] alu_a;
    wire [31:0] alu_b;
    wire [31:0] alu_result;
    wire zero;
    wire branch_taken;
    wire [31:0] jalr_target;

    wire reg_write;
    wire branch;
    wire jump;
    wire jalr;
    wire alu_src_a;
    wire alu_src_b;

    wire mem_read_int;
        wire mem_write_int;

    assign instr_addr = pc;
    assign funct3 = instruction[14:12];
    assign jalr_target = {alu_result[31:1], 1'b0};
    assign data_addr = alu_result;
    assign write_data = rs2_data;
    assign mem_read  = rst_n & mem_read_int;
    assign mem_write = rst_n & mem_write_int;

    program_counter pc1(.clk(clk),
                        .reset_n(rst_n),
                        .enable(1'b1),
                        .next_pc(next_pc),
                        .pc(pc));

    adder pc_adder(.d0(pc),
                   .d1(32'd4),
                   .y(pc_plus_4));

    control_unit cu(.instruction(instruction),
                    .rs1(rs1),
                    .rs2(rs2),
                    .rd(rd),
                    .alu_sel(alu_sel),
                    .imm_sel(imm_sel),
                    .reg_write(reg_write),
                    .mem_read(mem_read_int),
                    .mem_write(mem_write_int),
                    .branch(branch),
                    .jump(jump),
                    .jalr(jalr),
                    .alu_src_a(alu_src_a),
                    .alu_src_b(alu_src_b),
                    .wb_sel(wb_sel));

    register_file rg_file(.clk(clk),
                          .reset_n(rst_n),
                          .write_enable(reg_write),
                          .rs1(rs1),
                          .rs2(rs2),
                          .rd(rd),
                          .write_data(wb_data),
                          .read_data1(rs1_data),
                          .read_data2(rs2_data));

    immediate_generator imm_gen(.instruction(instruction),
                                .imm_sel(imm_sel),
                                .immediate(immediate));

    mux2 mux2_1(.d0(rs1_data),
                .d1(pc),
                .sel(alu_src_a),
                .y(alu_a));

    mux2 mux2_2(.d0(rs2_data),
                .d1(immediate),
                .sel(alu_src_b),
                .y(alu_b));

    alu alu_inst(.operand_a(alu_a),
                 .operand_b(alu_b),
                 .alu_sel(alu_sel),
                 .alu_result(alu_result),
                 .zero(zero));

    branch_comparator branch_comp(.rs1_data(rs1_data),
                                  .rs2_data(rs2_data),
                                  .funct3(funct3),
                                  .branch(branch),
                                  .branch_taken(branch_taken));

    next_pc_control next_pc_inst(.jump(jump),
                                 .jalr(jalr),
                                 .branch_taken(branch_taken),
                                 .pc_sel(pc_sel));

    mux3 mux3_1(.d0(pc_plus_4),
                .d1(alu_result),
                .d2(jalr_target),
                .sel(pc_sel),
                .y(next_pc));

    mux4 mux4_1(.d0(alu_result),
                .d1(read_data),
                .d2(pc_plus_4),
                .d3(immediate),
                .sel(wb_sel),
                .y(wb_data));
endmodule