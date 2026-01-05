`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 26.12.2025 13:13:09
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


module main_decoder(
    input wire [6:0] op,
    input wire zero,
    output wire pc_src,
    output wire result_src,
    output wire mem_write,
    output wire alu_src,
    output wire reg_write,
    output wire [1:0] alu_op,
    output wire [1:0] imm_src
    );

    wire branch;

    assign reg_write = ((op == 7'b0000011) | (op == 7'b0110011) | (op == 7'b0010011)) ? 1'b1 : 1'b0;

    assign mem_write = (op == 7'b0100011) ? 1'b1 : 1'b0;

    assign result_src = (op == 7'b0000011) ? 1'b1 : 1'b0;

    assign alu_src = ((op == 7'b0000011) | (op == 7'b0100011) | (op == 7'b0010011)) ? 1'b1 : 1'b0;

    assign branch = (op == 7'b1100011) ? 1'b1 : 1'b0;
    
    assign pc_src = branch & zero;

    assign imm_src = (op == 7'b0100011) ? 2'b01 : 
                     (op == 7'b1100011) ? 2'b10 :
                     (op == 7'b0010011) ? 2'b00 : 2'b00;

    assign alu_op = (op == 7'b0110011 | op == 7'b0010011) ? 2'b10 : 
                    (op == 7'b1100011) ? 2'b01 : 2'b00;

endmodule
