module counter(
    input clk, 
    input reset_n, 
    input enable, 
    output reg [WIDTH-1:0] result 
);
    parameter WIDTH = 4; 

    always @(posedge clk or negedge reset_n) begin
        if (!reset_n)
            result <= {WIDTH{1'b0}}; 
        else if (enable)
            result <= result + 1'b1;
    end
endmodule
