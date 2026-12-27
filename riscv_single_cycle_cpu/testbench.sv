module tb_riscv_single_cycle;
    logic clk;
    logic rst;
    logic [31:0] pc;
    logic [31:0] instruction;
    logic [31:0] alu_result;
    logic [31:0] write_data;

    riscv_single_cycle dut (
        .clk(clk),
        .rst(rst),
        .pc(pc),
        .instruction(instruction),
        .alu_result(alu_result),
        .write_data(write_data)
    );

    always #5 clk = ~clk;

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0, tb_riscv_single_cycle);

        clk = 0;
        rst = 1;
        #10;
        rst = 0;

        repeat (10) begin
            @(posedge clk);
            #1;
            $display("PC=%0d (0x%02h) | INSTR=%h | ALU=%0d | WD=%0d", pc, pc, instruction, alu_result, write_data);
        end

        $display("x1=%0d x2=%0d x3=%0d x4=%0d x5=%0d x6=%0d x7=%0d RAM[4]=%0d",
                 dut.u_rf.regs[1], dut.u_rf.regs[2], dut.u_rf.regs[3],
                 dut.u_rf.regs[4], dut.u_rf.regs[5], dut.u_rf.regs[6],
                 dut.u_rf.regs[7], dut.u_dmem.ram[1]);

        $finish;
    end
endmodule
