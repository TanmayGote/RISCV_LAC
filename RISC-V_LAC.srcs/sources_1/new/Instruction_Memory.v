`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04/16/2026 10:17:54 PM
// Design Name: 
// Module Name: Instruction_Memory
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


//module Instruction_Memory(A,RD,rst);
//    input [31:0] A;
//    input rst;
//    output [31:0] RD;
    
//    reg [31:0] Mem [1023:0];
    
//    assign RD = (rst == 0) ? 32'h0000_0000 : Mem[A[11:2]];  
    
//    initial begin
//        Mem[0] = 32'hFFC4A303;  
//    end
//endmodule

module Instruction_Memory(A,RD,rst);
    input [31:0] A;
    input rst;
    output [31:0] RD;
    
    reg [31:0] Mem [1023:0];
    
    assign RD = (rst == 0) ? 32'h0000_0000 : Mem[A[11:2]];
     integer idx;
    initial begin
//        for(idx = 0; idx < 1024; idx = idx + 1) begin
//            Mem[idx] = 32'h0000_0000;
//        end

        Mem[0] = 32'h00A4C0B3;  
//        Mem[1] = 32'h00832383;
//        Mem[0] = 32'h0064A423;
//        Mem[1] = 32'h00B62423;
//        Mem[0] = 32'h0062E233;
//        Mem[1] = 32'h00B62423;

    end
endmodule
