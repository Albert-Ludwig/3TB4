module pc (input clk, reset_n, branch, increment, input [7:0] newpc,
output reg [7:0] pc);
parameter RESET_LOCATION = 8'h00;



always @(posedge clk) begin
if(reset_n==0) begin
pc <= RESET_LOCATION;
end
else if (branch==1) begin
pc<=newpc;

end
else if(increment==1) begin
pc<= pc+8'b00000001;
end
end

endmodule