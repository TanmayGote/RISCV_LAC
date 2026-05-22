`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04/16/2026 11:20:27 PM
// Design Name: 
// Module Name: Data_Memory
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


//module Data_Memory(A,WD,WE,RD,clk,rst);

//    input [31:0] A,WD;
//    input clk,WE,rst;
    
//    output [31:0] RD;
    
//    reg [31:0] mem [1023:0];

//    always @ (posedge clk) begin
//        if(WE) 
//            mem[A[11:2]] <= WD;
//    end

//    assign RD = (rst == 0) ? 32'h0000_0000 : mem[A[11:2]];

////    initial begin
////        mem[28] = 32'h00000020;
////        //mem[40] = 32'h00000002;
////    end
//endmodule

module Data_Memory(A,WD,WE,RD,clk,rst);

    input [31:0] A,WD;
    input clk,WE,rst;
    
    output [31:0] RD;
    
    reg [31:0] mem [1023:0];
    integer idx;

//    initial begin
//        for(idx = 0; idx < 1024; idx = idx + 1) begin
//            mem[idx] = 32'h0000_0000;
//        end
//    end

    always @ (posedge clk) begin
        if(WE) 
            mem[A] <= WD;
    end

    assign RD = (~rst) ? 32'h0000_0000 : mem[A];
    
    initial begin 
        mem[28] = 32'h0000_0020;        
    end

endmodule
