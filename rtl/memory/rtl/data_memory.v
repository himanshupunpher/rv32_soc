module data_memory(
    input wire clk,
    input wire [31:0] data_addr,
    input wire [31:0] write_data,
    input wire mem_read,
    input wire mem_write,
    input wire [2:0] funct3,
    output reg [31:0] data
);

    reg [31:0] mem [0:255];
    wire [31:0] read_word = mem[data_addr[9:2]];
    reg [7:0] byte_data;
    reg [15:0] halfword_data;
    always @(posedge clk ) begin
        if(mem_write)begin
            case (funct3)
                3'b000: begin // SB
                    case (data_addr[1:0])
                        2'b00: mem[data_addr[9:2]][7:0]   <= write_data[7:0];
                        2'b01: mem[data_addr[9:2]][15:8]  <= write_data[7:0];
                        2'b10: mem[data_addr[9:2]][23:16] <= write_data[7:0];
                        2'b11: mem[data_addr[9:2]][31:24] <= write_data[7:0];
                    endcase
                end
                3'b001:begin //SH
                    case (data_addr[1:0])
                        2'b00: mem[data_addr[9:2]][15:0]   <= write_data[15:0];
                        2'b10: mem[data_addr[9:2]][31:16]  <= write_data[15:0];
                    endcase
                end
                3'b010: begin
                    if (data_addr[1:0] == 2'b00) begin
                        mem[data_addr[9:2]][31:0] <= write_data[31:0];
                    end
                end
                default: ;
            endcase
        end
    end
    always @(*) begin
        byte_data = 8'b0;
        halfword_data = 16'b0;
        case (data_addr[1:0])
            2'b00: byte_data = read_word[7:0];
            2'b01: byte_data = read_word[15:8];
            2'b10: byte_data = read_word[23:16];
            2'b11: byte_data = read_word[31:24];
        endcase
        case (data_addr[1:0])
            2'b00: halfword_data = read_word[15:0];
            2'b10: halfword_data = read_word[31:16];
        endcase
    end
    always @(*) begin
    data = 32'b0;
    if (mem_read) begin
        case (funct3)
            3'b000: data = {{24{byte_data[7]}}, byte_data};          // LB
            3'b001: if(data_addr[0] == 1'b0) data = {{16{halfword_data[15]}}, halfword_data}; // LH
            3'b010: if(data_addr[1:0] == 2'b00) data = read_word;       // LW
            3'b100: data = {24'b0 ,byte_data};                          // LBU
            3'b101: if(data_addr[0] == 1'b0) data = {16'b0 , halfword_data};  // LHU
            default: ;
        endcase
    end
end

endmodule