`timescale 1ns / 1ps

//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 28.12.2025 13:38:00
// Design Name: 
// Module Name: control_unit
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


module control_unit(
    input wire [6:0] op,
    input wire [2:0] funct3,
    input wire funct7,
    input wire zero,
    output wire pc_src,
    output wire result_src,
    output wire mem_write,
    output wire alu_src,
    output wire reg_write,
    output wire [2:0] alu_control,
    output wire [1:0] imm_src
    );

    wire [1:0] alu_op;
    main_decoder main_dec_inst (
        .op(op),
        .zero(zero),
        .pc_src(pc_src),
        .result_src(result_src),
        .mem_write(mem_write),
        .alu_src(alu_src),
        .reg_write(reg_write),
        .alu_op(alu_op),
        .imm_src(imm_src)
    );

    alu_decoder alu_dec_inst (
        .funct7(funct7),
        .funct3(funct3),
        .alu_op(alu_op),
        .op(op[5]), 
        .alu_control(alu_control)
    );
endmodule
