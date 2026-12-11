module control_unit (
    input [31:0] instruction,
    output wire [4:0] rs1,
    output wire [4:0] rs2,
    output wire [4:0] rd,
    output wire [3:0] alu_sel,
    output wire [2:0] imm_sel,
    output wire reg_write,
    output wire mem_read,
    output wire mem_write,
    output wire branch,
    output wire jump,
    output wire jalr,
    output wire alu_src_a,
    output wire alu_src_b, 
    output wire [1:0] wb_sel
);
wire [1:0] alu_op;

instruction_decoder inst1(.instruction(instruction),
                          .rs1(rs1),
                          .rs2(rs2),
                          .rd(rd),
                          .alu_op(alu_op),
                          .imm_sel(imm_sel),
                          .reg_write(reg_write),
                          .mem_read(mem_read),
                          .mem_write(mem_write),
                          .branch(branch),
                          .jump(jump),
                          .jalr(jalr),
                          .alu_src_a(alu_src_a),
                          .alu_src_b(alu_src_b),
                          .wb_sel(wb_sel));

alu_decoder inst2(.instruction(instruction),
                  .alu_op(alu_op),
                  .alu_sel(alu_sel));
    
endmodule