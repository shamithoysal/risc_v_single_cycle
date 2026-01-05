`timescale 1ns / 1ps

module alu(
    input wire [31:0] src_a,
    input wire [31:0] src_b,
    input wire [2:0] alu_control, // Changed to 3 bits to match Control Unit!
    output reg [31:0] alu_result, // Changed to reg for case statement
    output wire zero,
    output wire negative,
    output wire carry_out,
    output wire overflow
    );

    wire [31:0] sum;
    wire [31:0] src_b_mux;
    wire cout;

    // 1. Arithmetic Logic (Add/Sub)
    // If alu_control[0] is 1, we invert src_b (for SUB)
    assign src_b_mux = (alu_control[0]) ? ~src_b : src_b;
    
    // If alu_control[0] is 1, we add 1 (Cin) to complete 2's Complement
    assign {cout, sum} = src_a + src_b_mux + alu_control[0];

    // 2. Output MUX
    always @(*) begin
        case (alu_control)
            3'b000: alu_result = sum;               // ADD
            3'b001: alu_result = sum;               // SUB
            3'b010: alu_result = src_a & src_b;     // AND
            3'b011: alu_result = src_a | src_b;     // OR
            3'b101: alu_result = {{31{1'b0}}, sum[31]}; // SLT (Set Less Than)
            default: alu_result = 32'b0;
        endcase
    end

    // 3. Flags
    assign zero = (alu_result == 32'b0);
    assign negative = alu_result[31];
    assign carry_out = cout & (~alu_control[1]); // Only relevant for Arith
    assign overflow = ~(alu_control[1]) & (src_a[31] ^ sum[31]) & ~(src_a[31] ^ src_b_mux[31]);

endmodule