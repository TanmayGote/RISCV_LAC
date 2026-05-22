`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04/16/2026 04:32:11 PM
// Design Name: 
// Module Name: main_decoder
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


module main_decoder(op, zero, RegWrite,MemWrite,  ResultSrc, ALUSrc, ImmSrc, ALUOp,branch, PCSrc);
    
//    Input/Output
    input zero;
    input [6:0]op;
    
    output RegWrite, MemWrite, ResultSrc, ALUSrc, PCSrc,branch;
    output [1:0] ImmSrc, ALUOp;
    
    //Internal wire
    wire branch;
    
    assign RegWrite = ((op == 7'b0000011) | (op == 7'b0110011)) ? 1'b1 : 1'b0 ;
    assign MemWrite = (op == 7'b0100011) ? 1'b1 : 1'b0;
    assign ResultSrc = (op == 7'b0000011) ? 1'b1 : 1'b0;
    assign ALUSrc = ((op == 7'b0000011) | (op == 7'b0100011)) ? 1'b1 : 1'b0;
    
    assign ALUOp = (op == 7'b0110011) ? 2'b10 : (op == 7'b1100011) ? 2'b01 : 2'b00;
    assign ImmSrc = (op == 7'b1100011) ? 2'b10 : (op == 7'b0100011) ? 2'b01 : 2'b00;
    
    assign branch = (op == 7'b1100011) ? 1'b1 : 1'b0;
    assign PCSrc = branch & zero;
    
endmodule
