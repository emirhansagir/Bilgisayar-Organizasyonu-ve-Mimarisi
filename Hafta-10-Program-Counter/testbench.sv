`timescale 1ns/1ps

module tb_program_counter;
    logic       clk;
    logic       rst;
    logic       en;
    logic       jump_en;
    logic [7:0] jump_addr;
    logic [7:0] pc;

    program_counter dut (
        .clk(clk),
        .rst(rst),
        .en(en),
        .jump_en(jump_en),
        .jump_addr(jump_addr),
        .pc(pc)
    );

    initial begin
        clk = 1'b0;
        forever #5 clk = ~clk;
    end

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0, tb_program_counter);

        rst       = 1'b1;
        en        = 1'b0;
        jump_en   = 1'b0;
        jump_addr = 8'd0;

        #12;
        rst = 1'b0;
        en  = 1'b1;

        #30;
        en = 1'b0;

        #20;
        en        = 1'b1;
        jump_en   = 1'b1;
        jump_addr = 8'd20;

        #10;
        jump_en = 1'b0;

        #20;
        $finish;
    end

    initial begin
        $display("Zaman | rst en jump_en jump_addr | pc");
        #1;
        $display(" 0 ns |  %b   %b     %b        %2d     | %2d", rst, en, jump_en, jump_addr, pc);
        @(posedge clk);
        repeat (8) begin
            @(posedge clk);
            #1;
            $display("%2d ns |  %b   %b     %b        %2d     | %2d", ($time - 1), rst, en, jump_en, jump_addr, pc);
        end
    end
endmodule
