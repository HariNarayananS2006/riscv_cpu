module instr_mem(
    input  wire [31:0] addr,
    output reg  [31:0] instr
);

always @(*) begin
    case (addr[31:2])
        0: instr = 32'h008000EF; // jal x1, +8
        1: instr = 32'h00500113; // addi x2, x0, 5 (skip)
        2: instr = 32'h00900113; // addi x2, x0, 9
        default: instr = 32'h00000013; // NOP
    endcase
end

endmodule