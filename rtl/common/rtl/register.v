module register #(parameter WIDTH = 32)(
    input wire clk,
    input wire reset_n,
    input wire enable,
    input wire [WIDTH-1:0] d,
    output reg [WIDTH-1:0] q
);
always @(posedge clk or negedge reset_n) begin
    if(!reset_n) begin
        q <= {WIDTH{1'b0}};
    end
    else if (enable)begin
            q <= d;
        end
    end
endmodule
