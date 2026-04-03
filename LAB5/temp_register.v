module temp_register (input clk, reset_n, load, increment, decrement, input [7:0] data,
					output negative, positive, zero);

reg [7:0] temp_reg;

always @(posedge clk or negedge reset_n) begin
	if(!reset_n) begin
		temp_reg <= 8'd0;
	end
	
	else if(load) begin
		temp_reg <= data;
	end
	
	else if(increment) begin
		temp_reg <= temp_reg + 8'd1;
	end
	
	else if(decrement) begin
		temp_reg <= temp_reg - 8'd1;
	end
end

assign zero = (temp_reg == 8'd0);
assign positive = (temp_reg > 0 && temp_reg[7] == 0);
assign negative = (temp_reg[7] == 1);
					
endmodule
