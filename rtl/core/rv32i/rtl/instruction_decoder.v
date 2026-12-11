module instruction_decoder  (
    input wire [31:0] instruction,
    output wire [4:0] rs1,
    output wire [4:0] rs2,
    output wire [4:0] rd,
    output reg [1:0] alu_op,
    output reg [2:0] imm_sel,
    output reg reg_write,
    output reg mem_read,
    output reg mem_write,
    output reg branch,
    output reg jump,
    output reg jalr,
    output reg alu_src_a,
    output reg alu_src_b,
    output reg [1:0] wb_sel
);

wire [6:0] opcode;
assign opcode = instruction[6:0];
assign rs1 = instruction[19:15];
assign rs2 = instruction[24:20];
assign rd   = instruction[11:7];

always @(*) begin

    reg_write = 1'b0;
    mem_read  = 1'b0;
    mem_write = 1'b0;
    branch    = 1'b0;
    jump      = 1'b0;
    imm_sel = 3'b000;
    alu_op  = 2'b00;
    wb_sel = 2'b00;
    jalr = 1'b0;

    case (opcode)
    
        7'b0110011: begin //R-Type
            reg_write = 1'b1;
            alu_op = 2'b10;
            alu_src_a = 1'b0;
            alu_src_b = 1'b0;
        end

        7'b0010011: begin //I-Type
            reg_write = 1'b1;
            alu_op = 2'b11;
            imm_sel = 3'b000;
            alu_src_a = 1'b0;
            alu_src_b = 1'b1;
        end

        7'b0000011: begin // Load
            reg_write = 1'b1;
            mem_read  = 1'b1;
            imm_sel   = 3'b000;
            alu_op = 2'b00;
            alu_src_a = 1'b0;
            alu_src_b = 1'b1;
            wb_sel = 2'b01;
        end

        7'b0100011: begin // Store
            mem_write = 1'b1;
            imm_sel   = 3'b001;
            alu_op = 2'b00;
            alu_src_a = 1'b0;
            alu_src_b = 1'b1;
        end

        7'b1100011: begin // Branch
            imm_sel = 3'b010;
            branch  = 1'b1;
            alu_op  = 2'b01;
            alu_src_a = 1'b1;
            alu_src_b = 1'b1;
        end

        7'b1101111: begin // JAL
            reg_write = 1'b1;
            jump      = 1'b1;
            imm_sel   = 3'b100;
            alu_src_a = 1'b1;
            alu_src_b = 1'b1;
            wb_sel = 2'b10;
        end

        7'b1100111: begin // JALR
            reg_write = 1'b1;
            jump      = 1'b1;
            imm_sel   = 3'b000;
            alu_op = 2'b00;
            alu_src_a = 1'b0;
            alu_src_b = 1'b1;
            wb_sel = 2'b10;
            jalr = 1'b1;
        end

        7'b0110111: begin // LUI
            reg_write = 1'b1;
            imm_sel   = 3'b011;
            alu_src_a = 1'b0;
            alu_src_b = 1'b0;
            wb_sel = 2'b11;
        end

        7'b0010111: begin // AUIPC
            reg_write = 1'b1;
            imm_sel   = 3'b011;
            alu_op = 2'b00;
            alu_src_a = 1'b1;
            alu_src_b = 1'b1;
        end

        default: begin
            alu_src_a = 1'b0;
            alu_src_b = 1'b0;
        end

    endcase
end
    
endmodule