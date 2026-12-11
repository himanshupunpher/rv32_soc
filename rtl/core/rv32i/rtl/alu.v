module alu #(
    parameter WIDTH = 32
) (
    input wire [WIDTH-1:0] operand_a,
    input wire [WIDTH-1:0] operand_b,
    input wire [3:0] alu_sel,

    output reg [WIDTH-1:0] alu_result,
    output wire zero
);
localparam ADD = 4'b0000, SUB = 4'b0001, AND = 4'b0010, OR = 4'b0011, 
           XOR = 4'b0100, SLL = 4'b0101, SRL = 4'b0110, SRA = 4'b0111,
           SLT = 4'b1000, SLTU = 4'b1001;

always @(*) begin
    case (alu_sel)

        ADD: begin
            alu_result = operand_a + operand_b;
        end

        SUB: begin
            alu_result = operand_a - operand_b;
        end

        AND: begin
            alu_result = operand_a & operand_b;
        end

        OR: begin
            alu_result = operand_a | operand_b;
        end

        XOR: begin
            alu_result = operand_a ^ operand_b;
        end

        SLL: begin
            alu_result = operand_a << operand_b[4:0];
        end

        SRL: begin
            alu_result = operand_a >> operand_b[4:0];
        end

        SRA: begin
            alu_result = $signed(operand_a) >>> operand_b[4:0];
        end

        SLT: begin
            alu_result = $signed(operand_a) < $signed(operand_b) ? 1'b1 : 1'b0;
        end

        SLTU: begin
            alu_result = (operand_a < operand_b) ? 1'b1 : 1'b0;
        end

        default: begin
            alu_result = {WIDTH{1'b0}};
        end
    endcase
end
assign zero = (alu_result==0);
endmodule