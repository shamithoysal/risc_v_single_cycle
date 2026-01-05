`timescale 1ns / 1ps

module instruction_memory(
    input wire [31:0] a,
    input wire reset,
    output wire [31:0] rd
    );
    
    reg [31:0] mem [1023:0];

    initial begin
        $readmemh("C:/Data/VerilogProjects/risc_v_single_cycle/risc_v_single_cycle.srcs/sources_1/new/program.mem", mem);
    end

    assign rd = (reset) ? 32'h00000000 : mem[a[31:2]];

endmodule