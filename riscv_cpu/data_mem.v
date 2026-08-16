module data_mem (
    input wire clk,
    input wire we, //write enable
    input wire [31:0] addr,
    input wire [31:0] wd, //data to be written
    output wire [31:0] rd //read data
);
    reg [31:0] mem [255:0];

    //read (combinational)
    assign rd = mem[addr[31:2]];

    always @(posedge clk) begin
        if (we) 
            mem[addr[31:2]] <= wd;
    end
endmodule