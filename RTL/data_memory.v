module data_memory(
    input wire clk,
    input wire write_enable,
    input wire [31:0] a,    
    input wire [31:0] wd,
    output wire [31:0] rd
    );

    reg [31:0] mem [1023:0]; 

    integer i;
    initial begin
        for (i=0; i<1024; i=i+1)
            mem[i] = 32'b0;
    end
    
    assign rd = mem[a[31:2]]; 

    always @(posedge clk) begin
        if (write_enable) begin
            mem[a[31:2]] <= wd;
        end
    end

endmodule