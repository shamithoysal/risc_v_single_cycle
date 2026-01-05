`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 26.12.2025 12:55:28
// Design Name: 
// Module Name: register_file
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


module register_file(
    input wire clk,
    input wire [4:0] a1,
    input wire [4:0] a2,
    input wire [4:0] a3,
    input wire write_enable,
    input wire [31:0] write_data,
    output wire [31:0] rd1,
    output wire [31:0] rd2
    );

    reg [31:0] registers [31:0];

    integer i;
    initial begin
        for (i=0; i<32; i=i+1)
            registers[i] = 32'b0;
    end

    assign rd1 = (a1 == 5'b0) ? 32'b0 : registers[a1];
    assign rd2 = (a2 == 5'b0) ? 32'b0 : registers[a2];

    always @(posedge clk) begin
        if (write_enable && (a3 != 5'b0)) begin
            registers[a3] <= write_data;
        end
    end

endmodule
   