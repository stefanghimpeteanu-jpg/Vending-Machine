`timescale 1ns / 1ps

module testbench();
    logic clk, rst, in_50_b, in_100_b;
    logic give_cioco;

    automatcafea_mealy automat_0 (.*);

    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    initial begin
        in_50_b = 0; in_100_b = 0;
        rst = 1;
        @(negedge clk); rst = 0;
        
        repeat(2) @(negedge clk);
        in_100_b = 1; @(negedge clk); in_100_b = 0;
        
        repeat(2) @(negedge clk);
        in_100_b = 1; @(negedge clk); in_100_b = 0;
        
        repeat(2) @(negedge clk);
        in_100_b = 1; @(negedge clk); in_100_b = 0;
        
        repeat(4) @(negedge clk);
        in_50_b = 1; in_100_b = 1;
        @(negedge clk); 
        in_50_b = 0; in_100_b = 0;
        
        repeat(2) @(negedge clk);
        in_50_b = 1; @(negedge clk); in_50_b = 0;
        
        repeat(5) @(negedge clk);
        $stop();
    end

endmodule
