module program_counter #(parameter WIDTH = 32) (
    input wire clk,
    input wire reset_n,
    input wire enable,
    input [WIDTH-1:0] next_pc,
    output reg [WIDTH-1:0] pc
);
    always @(posedge clk or negedge reset_n) begin
        if(!reset_n) begin
            pc <= {WIDTH{1'b0}};
        end
        else if(enable) begin
            pc <= next_pc;
        end
    end
endmodule