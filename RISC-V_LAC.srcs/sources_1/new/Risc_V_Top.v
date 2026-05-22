`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04/17/2026 09:05:18 PM
// Design Name: 
// Module Name: Risc_V_Top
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

`include "P_c.v"
`include "Alu_decoder.v"
`include "ALU.v"
`include "Data_Memory.v"
`include "Instruction_Memory.v"
`include "Register_file.v"
`include "main_decoder.v"
`include "Sign_Extend.v"
`include "Control_Unit_Top.v"
`include "PC_Adder.v"


module Risc_V_Top(clk,rst);
    
    input clk,rst;
    
    wire [31:0] PC_Top,RD_Instr,RD1_Top,RD2_Top,Imm_Ext_Top,ALUResult,ReadData,PCPlus4;
    wire RegWrite,MemWrite_Top,ALUSrc_Top,ResultSrc_Top,branch_Top;
    wire[2:0] ALUControl_Top;
    wire [1:0] ImmSrc_Top;
    
    wire [31:0] RD3_Top;       
    wire [31:0] LAC_Result;    
    wire [31:0] ALU_Final;     
    
    wire [31:0] ALU_B_Input;


    P_c PC(
        .clk(clk),
        .rst(rst),
        .PC(PC_Top),
        .PC_NEXT(PCPlus4)
    );
    
    Instruction_Memory Instruction_Memory(
        .rst(rst),
        .A(PC_Top),
        .RD(RD_Instr)
    );
    
    Register_file Register_file(
        .clk(clk),
        .rst(rst),
        .WE3(RegWrite),
        .WD3(ReadData),
        .A1(RD_Instr[19:15]),
        .A2(RD_Instr[24:20]),
        .A3(RD_Instr[11:7]),
        .RD1(RD1_Top),
        .RD2(RD2_Top),
        .RD3(RD3_Top)   
    );
    
    Sign_Extend Sign_Extend(
        .In(RD_Instr),
        .Imm_Ext(Imm_Ext_Top),
        .ImmSrc(ImmSrc_Top[0])
    );
    
    // Add this assign
    assign ALU_B_Input = (ALUControl_Top == 3'b110) ? RD2_Top : Imm_Ext_Top;
    
    ALU ALU(
        .A(RD1_Top),
        .B(ALU_B_Input),
        .ACC(RD3_Top),
        .ALUControl(ALUControl_Top), 
        .Result(ALUResult),
        .LAC_Result(LAC_Result),
        .Z(),
        .N(),
        .V(),
        .C()
     );
     
     assign ALU_Final = (ALUControl_Top == 3'b110) ? LAC_Result : ALUResult;
     
     Control_Unit_Top Control_Unit_Top(
        .op(RD_Instr[6:0]),
        .RegWrite(RegWrite),
        .ImmSrc(ImmSrc_Top),
        .ALUSrc(ALUSrc_Top),
        .MemWrite(MemWrite_Top),
        .ResultSrc(ResultSrc_Top),
        .branch(branch_Top),
        .funct3(RD_Instr[14:12]),
        .funct7(RD_Instr[6:0]),
        .ALUControl(ALUControl_Top)
     );
     
     Data_Memory Data_Memory(
        .A(ALU_Final),
        .WD(RD2_Top),
        .WE(MemWrite_Top),
        .RD(ReadData),
        .clk(clk),
        .rst(rst)
     ); 
     
     PC_Adder PC_Adder(
        .a(PC_Top),
        .b(32'd4),
        .c(PCPlus4)
     );
endmodule
