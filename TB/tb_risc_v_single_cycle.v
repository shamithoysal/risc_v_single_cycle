`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 28.12.2025 14:04:36
// Design Name: 
// Module Name: tb_risc_v_single_cycle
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



module tb_single_cycle();

    reg clk;
    reg reset;

    // Connect the Testbench to your Top Module
    single_cycle_top dut (
        .clk(clk),
        .reset(reset)
    );

    // 1. Clock Generation (10ns period)
    always begin
        #5 clk = ~clk;
    end

    // 2. Test Sequence
    initial begin
        // Initialize
        clk = 0;
        reset = 1;

        // Hold reset for a moment
        #10;
        reset = 0; 
        
        // Let the processor run for 100ns
        #100;
        
        // Stop simulation
        $stop;
    end

endmodule
