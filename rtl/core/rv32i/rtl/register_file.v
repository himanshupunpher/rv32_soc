module register_file #(
    parameter WIDTH = 32
) ( 
    input wire clk,
    input wire reset_n,
    input wire write_enable,
    input wire [4:0] rs1,
    input wire [4:0] rs2,
    input wire [4:0] rd, //write address
    input wire [WIDTH-1:0] write_data,
    output wire [WIDTH-1:0] read_data1,
    output wire [WIDTH-1:0] read_data2
);
    reg [WIDTH-1:0] registers[0:31];
    integer i;
    always @(posedge clk or negedge reset_n) begin
        if(!reset_n) begin
            for(i=0; i<32; i=i+1) begin 
                registers[i] <= {WIDTH{1'b0}};
            end
        end
        else if(write_enable && rd) begin
            registers[rd] <= write_data;
        end

    end
    assign read_data1 = rs1 ? registers[rs1] : {WIDTH{1'b0}};
    assign read_data2 = rs2 ? registers[rs2] : {WIDTH{1'b0}};
endmodule