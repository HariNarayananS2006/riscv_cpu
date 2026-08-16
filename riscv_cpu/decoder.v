module decoder (
    input  wire [31:0] instr, //input instruction
    output wire [6:0] opcode, //opcode
    output wire [4:0] rd, //write address
    output wire [4:0] rs1, //source 1 address
    output wire [4:0] rs2, //source 2 address
    output wire [2:0] funct3,
    output wire [6:0] funct7,
    output wire [31:0] imm_i, //immediate (i type, used by lw, addi, etc)
    output wire [31:0] imm_s, //immediate (s type, used by sw)
    output wire [31:0] imm_b, //immediate (b type, branch)
    output wire [31:0] imm_j //immediate (j type, for jump)
);

assign opcode = instr[6:0];
assign rd = instr[11:7];
assign funct3 = instr[14:12];
assign rs1 = instr[19:15];
assign rs2 = instr[24:20];
assign funct7 = instr[31:25];

//I-type immediate (sign-extended)
assign imm_i = {{20{instr[31]}}, instr[31:20]};

//S-type immediate 
assign imm_s = {{20{instr[31]}}, instr[31:25], instr[11:7]};

//B-type immediate
assign imm_b = {{19{instr[31]}},
                instr[31],
                instr[7],
                instr[30:25],
                instr[11:8],
                1'b0};

//J-type immediate 
assign imm_j = {{11{instr[31]}},
                instr[31],
                instr[19:12],
                instr[20],
                instr[30:21],
                1'b0};

endmodule