`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04/18/2026 08:03:05 PM
// Design Name: 
// Module Name: Risc_V_Top_tb
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module Risc_V_Top_tb();
    reg clk,rst;
    
    Risc_V_Top uut(
        .clk(clk),
        .rst(rst)
    );
    
    always #50 clk = ~clk;

    initial begin
        clk = 1'b0;
    end

    initial begin
        $dumpfile("Risc_V_Top.vcd");
        $dumpvars(0);
    
        rst = 1'b0;
        #100;
    
        rst = 1'b1;
        #1000;
        $finish;
    end 
endmodule
