module regfile (
    input wire clk,
    input wire we, //write enable
    input wire [4:0] rs1, //source 1
    input wire [4:0] rs2, //source 2
    input wire [4:0] rd, //write index
    input wire [31:0] wd, //write data (to be written)
    output wire [31:0] rd1, //read data 1
    output wire [31:0] rd2 //read data 2
);

reg [31:0] regs [31:0];

//read
assign rd1 = (rs1 == 0) ? 32'b0 : regs[rs1];
assign rd2 = (rs2 == 0) ? 32'b0 : regs[rs2];

//write
always @(posedge clk) begin
    if (we && rd != 0) begin
        regs[rd] <= wd;
    end
end  

endmodule