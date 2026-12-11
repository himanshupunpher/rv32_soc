module alu_decoder (
    input wire [31:0] instruction,
    input wire [1:0] alu_op,
    output reg [3:0] alu_sel
);
    
    reg [2:0] funct3;
    reg [6:0] funct7;

    always @(*) begin
        alu_sel = 4'b000;
        funct3[2:0] = {3{1'b0}};
        funct7[6:0] = {7{1'b0}};

        case (alu_op)
            2'b00: alu_sel = 4'b0000;
            2'b01: alu_sel = 4'b0000;
            2'b10: begin //Rtype
                funct3[2:0] = instruction[14:12];
                funct7[6:0] = instruction[31:25];
                case (funct3)
                    3'b000: begin
                        if (funct7 == 7'b0000000) begin
                            alu_sel = 4'b0000;
                        end
                        else if (funct7 == 7'b0100000)begin
                            alu_sel = 4'b0001;
                        end
                    end 

                    3'b001: if (funct7 == 7'b0000000)
                            alu_sel = 4'b0101;
                    3'b010: if (funct7 == 7'b0000000) 
                            alu_sel = 4'b1000;
                    3'b011: if (funct7 == 7'b0000000)
                            alu_sel = 4'b1001;
                    3'b100: if (funct7 == 7'b0000000) 
                            alu_sel = 4'b0100;
                    3'b101: begin
                        if (funct7 == 7'b0000000) begin
                            alu_sel = 4'b0110;
                        end
                        else if (funct7 == 7'b0100000)begin
                            alu_sel = 4'b0111;
                        end
                    end 
                    3'b110: if (funct7 == 7'b0000000) 
                            alu_sel = 4'b0011;
                    3'b111: if (funct7 == 7'b0000000) 
                            alu_sel = 4'b0010;
                    default: alu_sel = 4'b0000;
                endcase
            end
            2'b11: begin  //Itype
                funct3[2:0] = instruction[14:12];
                funct7[6:0] = instruction[31:25];
                case (funct3)
                    3'b000: alu_sel = 4'b0000;
                    3'b001: if (funct7 == 7'b0000000)
                            alu_sel = 4'b0101;
                    3'b010: alu_sel = 4'b1000;
                    3'b011: alu_sel = 4'b1001;
                    3'b100: alu_sel = 4'b0100;
                    3'b101: begin
                        if (funct7 == 7'b0000000) begin
                            alu_sel = 4'b0110;
                        end
                        else if (funct7 == 7'b0100000)begin
                            alu_sel = 4'b0111;
                        end
                    end 
                    3'b110: alu_sel = 4'b0011;
                    3'b111: alu_sel = 4'b0010;
                    default: alu_sel = 4'b0000;
                endcase
            end
            default: alu_sel = 4'b0000;
        endcase 
    end
    
endmodule