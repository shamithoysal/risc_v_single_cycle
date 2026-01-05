`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 26.12.2025 13:13:09
// Design Name: 
// Module Name: alu_decoder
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


module alu_decoder(
    input wire funct7,
    input wire [2:0] funct3,
    input wire [1:0] alu_op,
    input wire op,
    output wire [2:0] alu_control
    );

    assign alu_control = 
        (alu_op == 2'b00) ? 3'b000 : 
        (alu_op == 2'b01) ? 3'b001 : 
        (alu_op == 2'b10) ? (
            (funct3 == 3'b010) ? 3'b101 : 
            (funct3 == 3'b110) ? 3'b011 : 
            (funct3 == 3'b111) ? 3'b010 : 
            (funct3 == 3'b000 & {op, funct7} == 2'b11) ? 3'b001 : 
            3'b000 
        ) :
        3'b000; 

endmodule
