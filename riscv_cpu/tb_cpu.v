`timescale 1ns/1ns

module tb_cpu;

reg clk = 0;
reg reset = 1;

cpu_top dut(
    .clk(clk),
    .reset(reset)
);

//Clock: 10ns period
always #5 clk = ~clk;

initial begin
    #10 reset = 0;
    #100 $finish;
end

initial begin
    $monitor("PC=%h rs1=%0d rs2=%0d rd=%0d A=%0d B=%0d RESULT=%0d",
      dut.pc_current,
      dut.rs1,
      dut.rs2,
      dut.rd,
      dut.reg_rs1,
      dut.alu_b,
      dut.alu_result);
end

endmodule

/* 
initial begin
    $monitor("PC=%h rs1=%0d rs2=%0d rd=%0d A=%0d B=%0d RESULT=%0d",
      dut.pc_current,
      dut.rs1,
      dut.rs2,
      dut.rd,
      dut.reg_rs1,
      dut.alu_b,
      dut.alu_result);
end
*/