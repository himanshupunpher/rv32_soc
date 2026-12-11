module comparator #(parameter WIDTH = 32)(
	input wire [WIDTH-1:0] A,
	input wire [WIDTH-1:0] B,
	input wire  signed_mode,
	output wire equal,
	output wire less,
	output wire greater
);
	assign equal = (A==B);
	assign less = signed_mode ? ($signed(A) < $signed(B)) : (A < B);
	assign greater = signed_mode ? ($signed(A) > $signed(B)) : (A > B);

endmodule
