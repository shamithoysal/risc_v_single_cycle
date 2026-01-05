`timescale 1ns / 1ps


module single_cycle_top(
    input wire clk,
    input wire reset
    );

    // --------------------------------------------------------------
    // Datapath Wires
    // --------------------------------------------------------------
    wire [31:0] instruction;
    wire [31:0] pc_out;
    wire [31:0] pc_next;
    wire [31:0] pc_plus_4;
    wire [31:0] pc_target;
    wire [31:0] src_a;
    wire [31:0] src_b;
    wire [31:0] rd2_out;
    wire [31:0] imm_extend;
    wire [31:0] alu_result;
    wire [31:0] data_memory_read_data;
    wire [31:0] result;

    // --------------------------------------------------------------
    // Control Signal Wires 
    // --------------------------------------------------------------
    wire reg_write;
    wire mem_write;       
    wire alu_src;         
    wire result_src;     
    wire pc_src;          
    wire [1:0] imm_src;   
    wire [2:0] alu_control; 

    // ALU Flags
    wire zero;
    wire negative;
    wire carry_out;
    wire overflow;

    // --------------------------------------------------------------
    // Module Instantiations
    // --------------------------------------------------------------
    control_unit cu_inst (
        .op(instruction[6:0]),
        .funct3(instruction[14:12]),
        .funct7(instruction[30]),
        .zero(zero),
        .pc_src(pc_src),
        .result_src(result_src),
        .mem_write(mem_write),
        .alu_src(alu_src),
        .reg_write(reg_write),
        .alu_control(alu_control),
        .imm_src(imm_src)
    );

    program_counter pc_inst (
        .clk(clk),
        .reset(reset),
        .pc_next(pc_next),
        .pc(pc_out)
    );

    instruction_memory im_inst (
        .a(pc_out),
        .reset(reset),
        .rd(instruction)
    );

    register_file rf_inst (
        .clk(clk),
        .write_enable(reg_write),
        .a1(instruction[19:15]),
        .a2(instruction[24:20]),
        .a3(instruction[11:7]),
        .write_data(result),
        .rd1(src_a),
        .rd2(rd2_out)
    );

    extend ext_inst (
        .imm_input(instruction[31:7]),
        .imm_src(imm_src),
        .imm_extend(imm_extend)
    );

    
    assign src_b = (alu_src == 1'b0) ? rd2_out : imm_extend;

    alu alu_inst (
        .src_a(src_a),
        .src_b(src_b),
        .alu_control(alu_control),
        .alu_result(alu_result),
        .zero(zero),
        .negative(negative),
        .carry_out(carry_out),
        .overflow(overflow)
    );

    data_memory dm_inst (
        .clk(clk),
        .a(alu_result),
        .wd(rd2_out),
        .write_enable(mem_write),
        .rd(data_memory_read_data) 
    );

    // --------------------------------------------------------------
    // Next PC Logic & Result Mux
    // --------------------------------------------------------------

    // Result Mux (ALU Result vs Data Memory)
    assign result = (result_src == 1'b0) ? alu_result : data_memory_read_data;

    // PC Adder
    assign pc_plus_4 = pc_out + 4;
    
    // Branch Target Adder
    assign pc_target = pc_out + imm_extend;

    // PC Source Mux
    assign pc_next = (pc_src == 1'b0) ? pc_plus_4 : pc_target;

endmodule