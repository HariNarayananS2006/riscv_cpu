module alu (
    input wire [31:0]a,
    input wire [31:0]b,
    input wire sub,
    output wire [31:0]result,
    output wire zero
);

assign result = (sub == 1)? (a-b):(a+b);
assign zero = (result == 32'b0); 
    
endmodule