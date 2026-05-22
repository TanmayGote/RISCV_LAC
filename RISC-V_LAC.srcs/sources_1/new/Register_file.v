`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04/16/2026 11:03:43 PM
// Design Name: 
// Module Name: Register_file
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


module Register_file(A1,A2,A3,WD3,WE3,clk,rst,RD1,RD2,RD3);

    input [4:0] A1,A2,A3;
    input clk,rst,WE3;
    input [31:0] WD3;
    
    output[31:0] RD1,RD2;
    output [31:0] RD3;   
    
    reg[31:0] Registers[31:0];
    
    //read
    integer i;
   
    assign RD1 = (!rst) ? 32'h0000_0000 : Registers[A1];
    assign RD2 = (!rst) ? 32'h0000_0000 : Registers[A2];
    assign RD3 = (!rst) ? 32'h0000_0000 : Registers[A3];
    always @(posedge clk )begin
        if(WE3)begin
            Registers[A3] <= WD3;
        end 
     end
     
    initial begin
//        Registers[9] = 32'h000000020;
//        Registers[10] = 32'h00000004;

        Registers[9]  = 32'd2_000_000;  
        Registers[10] = 32'd3_000_000;  
        
    end
     
endmodule
