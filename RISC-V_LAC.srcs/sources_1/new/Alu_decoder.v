`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04/16/2026 05:32:50 PM
// Design Name: 
// Module Name: Alu_decoder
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


module Alu_decoder(ALUOp,op,funct3,funct7,ALUControl);

    input [1:0]ALUOp;
    input [6:0] op, funct7;
    input [2:0] funct3;
    output[2:0] ALUControl;
    
    wire [1:0] concatenation;
    
    assign concatenation = {op, funct7};
    
    assign ALUControl = (ALUOp == 2'b00) ? 3'b000 : 
                        (ALUOp == 2'b01) ? 3'b001 :
                        ((ALUOp == 2'b10) & (funct3 == 3'b010)) ? 3'b101 :
                        ((ALUOp == 2'b10) & (funct3 == 3'b110)) ? 3'b011 :  
                        ((ALUOp == 2'b10) & (funct3 == 3'b111)) ? 3'b010 :
                        ((ALUOp == 2'b10) & (funct3 == 3'b000) & (concatenation == 2'b11) ) ? 3'b001 :
                        ((ALUOp == 2'b10) & (funct3 == 3'b000) & (concatenation != 2'b11) ) ? 3'b000 : 
                        ((ALUOp == 2'b10) & (funct3 == 3'b100)) ? 3'b110 : 3'b000; //for log instruction
endmodule
