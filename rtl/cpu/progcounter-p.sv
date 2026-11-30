module prog_counter(
    input clk, rst, b_ena,
    input stall, halt,
    input [31:0] target,
    output reg [31:0] addr,
    output logic [31:0] next_pc;
);


    always_comb begin
        if (rst) begin
            next_pc = 32'h0;
        end else if (stall || halt) begin
            next_pc = addr;
        end else if (b_ena) begin
            next_pc = target;
        end else begin
            next_pc = addr + 4; 
        end
    end

    always_ff @(posedge clk) begin
        addr <= next_pc;
    end
    
endmodule
