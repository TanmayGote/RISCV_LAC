`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04/14/2026 02:56:42 PM
// Design Name: 
// Module Name: ALU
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


module ALU(A,B,ACC,ALUControl, Result,Z,N,V,C,LAC_Result);
    input [31:0] A,B;
    input [2:0] ALUControl;
    output [31:0] Result;
    output Z,N,V,C;
    input [31:0] ACC;   
//    Z : Zero Flag
//    N : Negative Flag
//    V : Overflow Flag
//    C : Carry Flag
    
    //declaring the internal wires
    wire[31:0] a_and_b;
    wire[31:0] a_or_b;
    wire[31:0] not_b;
    
    wire[31:0] mux_1,sum;
    wire[31:0] mux_2;
    
    wire[31:0] slt;

    wire cout;
        
    assign a_and_b = A & B; // AND Operation
    assign a_or_b = A | B; // OR Operation
    assign not_b = ~B; // NOT Operation
    
    localparam SCALE = 32'd1_000_000;
    localparam LN2   = 32'd693_147;

    reg [31:0] ln_result_A;
    reg [31:0] ln_result_B;
    reg [31:0] Result_reg;
    
    task automatic ln_fixed;
    input  [31:0] x;
    output [31:0] out;
    reg [31:0] xr;
    integer kk;
    reg signed [63:0] zz, t, s;
    begin
        if (x == 0) begin
            out = 32'd0;
        end else begin
            xr = x; kk = 0;
            while (xr > 32'd1_500_000) begin
                xr = xr >> 1;
                kk = kk + 1;
            end
            while (xr < 32'd500_000 && xr > 0) begin
                xr = xr << 1;
                kk = kk - 1;
            end

                zz = (($signed({32'd0,xr}) - $signed({32'd0,SCALE})) * $signed(64'd1_000_000)) / ($signed({32'd0,xr}) + $signed({32'd0,SCALE}));

                s = zz;

                t = (zz*zz*zz) / (64'd1_000_000*64'd1_000_000); s = s + t/3;
                t = (t *zz*zz) / (64'd1_000_000*64'd1_000_000); s = s + t/5;
                t = (t *zz*zz) / (64'd1_000_000*64'd1_000_000); s = s + t/7;
                t = (t *zz*zz) / (64'd1_000_000*64'd1_000_000); s = s + t/9;
                t = (t *zz*zz) / (64'd1_000_000*64'd1_000_000); s = s + t/11;

                s = s * 2;
                s = s + ($signed(kk) * $signed({32'd0,LN2}));
                out = s[31:0];
            end
        end
    endtask
    
    assign mux_1 = (ALUControl[0] == 1'b0)? B : not_b;
    
    //Addition/Subtraction
    assign {cout,sum} = A + mux_1 + ALUControl[0];
    
    //Zero extention
    assign slt = {{31{1'b0}},sum[31]};
    
    assign Result = (ALUControl[2:0] == 3'b000) ? sum : 
                   (ALUControl[2:0] == 3'b001) ? sum : 
                   (ALUControl[2:0] == 3'b010) ? a_and_b : 
                   (ALUControl[2:0] == 3'b011) ? a_or_b :
                   (ALUControl[2:0] == 3'b101) ? slt : 32'h0000_0000;

    always @(*) begin
        if (ALUControl == 3'b110) begin
            ln_fixed(A, ln_result_A);   
            ln_fixed(B, ln_result_B);     
            Result_reg = ln_result_A + ln_result_B;   
        end else begin
            Result_reg = 32'h0;
        end
    end
    
    output [31:0] LAC_Result;   // LAC output only
    assign LAC_Result = Result_reg;
                 
    assign Z = &(~Result);
    assign N = Result[31]; //-Ve Flag
    assign C = (~ALUControl[1]) & (cout); // Carry FLag
    
    assign V =  (~ALUControl[1]) & (A[31] ^ sum[31]) & (~(A[31] ^ B[31] ^ ALUControl[0]));  // OverFlow Flag     
endmodule
