module cpu_top(
    input wire clk,
    input wire reset
);

//from pc.v
wire [31:0] pc_current;
wire [31:0] pc_next;

//from instr_mem.v
wire [31:0] instruction;

//from decoder.v
wire [6:0]  opcode;
wire [4:0]  rd, rs1, rs2;
wire [2:0]  funct3;
wire [6:0]  funct7;
wire [31:0] imm_i;
wire [31:0] imm_s;
wire [31:0] imm_b;
wire [31:0] imm_j;

//from regfile.v
wire [31:0] reg_rs1;
wire [31:0] reg_rs2;

//checking opcode
wire is_addi = (opcode == 7'b0010011); //addi
wire is_add  = (opcode == 7'b0110011); //add
wire is_lw = (opcode == 7'b0000011); //load word
wire is_sw = (opcode == 7'b0100011); //store word
wire is_beq = (opcode == 7'b1100011); //branch if equal
wire is_jal  = (opcode == 7'b1101111); //jump and link
wire is_jalr = (opcode == 7'b1100111); //jump and link register

wire alu_sub = is_beq;  //alu subtraction

//from/to alu
wire [31:0] alu_b;
wire [31:0] alu_result;
wire alu_zero;

//data memory 
wire [31:0] mem_data;

//data to be written
wire [31:0] write_data;

//branch target
wire [31:0] branch_target;
assign branch_target = pc_current + imm_b;

//jump targets
wire [31:0] jal_target;
wire [31:0] jalr_target;

assign jal_target  = pc_current + imm_j;
assign jalr_target = (reg_rs1 + imm_i) & ~32'b1;

//pc jumps to next instruction
wire [31:0] pc_plus4;
assign pc_plus4 = pc_current + 32'd4;

assign pc_next = is_jal  ? jal_target  :
    is_jalr ? jalr_target :
    branch_taken ? branch_target : 
    pc_plus4;

//deciding regwrite
wire reg_write = is_addi || is_add || is_lw || is_jal || is_jalr;

//branch if equal
wire branch_taken = is_beq && alu_zero;

//b = immediate if needed
assign alu_b =
    is_addi ? imm_i :
    is_lw   ? imm_i :
    is_sw   ? imm_s :
              reg_rs2;

//assigning write data
assign write_data =
    is_lw  ? mem_data   :
    is_jal ? pc_plus4   :
    is_jalr? pc_plus4   :
             alu_result;

//program counter
pc u_pc (
    .clk(clk),
    .reset(reset),
    .pc_next(pc_next),
    .pc(pc_current)
);

//instruction fetch
instr_mem u_imem(
    .addr(pc_current),
    .instr(instruction)
);

//decoding instruction
decoder u_decoder (
    .instr(instruction),
    .opcode(opcode),
    .rd(rd),
    .rs1(rs1),
    .rs2(rs2),
    .funct3(funct3),
    .funct7(funct7),
    .imm_i(imm_i),
    .imm_s(imm_s),
    .imm_b(imm_b),
    .imm_j(imm_j)
);

//accessing regfile
regfile u_regfile (
    .clk(clk),
    .we(reg_write),      
    .rs1(rs1),
    .rs2(rs2),
    .rd(rd),
    .wd(write_data),
    .rd1(reg_rs1),
    .rd2(reg_rs2)
);

//calling alu
alu u_alu (
    .a(reg_rs1),
    .b(alu_b),
    .sub(alu_sub),
    .result(alu_result),
    .zero(alu_zero)
);

//data memory
data_mem u_dmem (
    .clk(clk),
    .we(is_sw),
    .addr(alu_result),
    .wd(reg_rs2),
    .rd(mem_data)
);

endmodule