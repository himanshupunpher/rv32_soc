module next_pc_control (
    input wire jump,
    input wire jalr,
    input wire branch_taken,
    output reg [1:0] pc_sel
);
always @(*) begin
    if (jump && jalr)
        pc_sel = 2'b10;
    else if (jump || branch_taken)
        pc_sel = 2'b01;
    else
        pc_sel = 2'b00;
end

endmodule