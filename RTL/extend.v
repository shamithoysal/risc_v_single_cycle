`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 27.12.2025 17:47:36
// Design Name: 
// Module Name: extend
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


module extend(
    input wire [31:7] imm_input,
    input wire [1:0] imm_src,
    output reg [31:0] imm_extend
    );

    always @(*) begin
        case(imm_src)
            2'b00: imm_extend = {{20{imm_input[31]}}, imm_input[31:20]};
            2'b01: imm_extend = {{20{imm_input[31]}}, imm_input[31:25], imm_input[11:7]};
            2'b10: imm_extend = {{20{imm_input[31]}}, imm_input[7], imm_input[30:25], imm_input[11:8], 1'b0};
            2'b11: imm_extend = {{12{imm_input[31]}}, imm_input[19:12], imm_input[20], imm_input[30:21], 1'b0};
            default: imm_extend = 32'b0;
        endcase
    end

endmodule
