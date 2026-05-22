`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04/16/2026 10:46:31 PM
// Design Name: 
// Module Name: P_c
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


module P_c(PC_NEXT,PC,rst,clk);

    input [31:0] PC_NEXT;
    input rst,clk;
    output reg [31:0] PC;
//     output reg [31:0] PC = 32'h0000_0000;
    
    always@(posedge clk)begin
        if(rst == 1'b0) begin
            PC <= 32'h0000_0000;;
        end else begin
            PC <= PC_NEXT;
        end
    end
endmodule
