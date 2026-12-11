module adder #(parameter WIDTH = 32)(
    input wire [WIDTH-1:0] d0,
    input wire [WIDTH-1:0] d1,
    output wire [WIDTH-1:0] y
);
    assign y = d1 + d0;
endmodule
