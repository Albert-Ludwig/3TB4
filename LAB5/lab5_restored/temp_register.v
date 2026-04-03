module temp_register (input clk, reset_n, load, increment, decrement, input [7:0] data,
					output negative, positive, zero);

reg signed [7:0] register;
reg neg_reg, pos_reg, zero_reg;
assign negative = neg_reg;
assign positive = pos_reg;
assign zero = zero_reg;
					
always @(posedge clk) begin
	if (!reset_n)begin
		register <= 8'b0;
	end
	else begin
		if (load) begin
			register <= data;
		end
		else begin
			if (increment) begin
				register <= register + 8'b00000001;
			end
			else if (decrement) begin
				register <= register - 8'b00000001;
			end
		end
		if (register < 0) begin
			neg_reg <= 1;
			pos_reg <= 0;
			zero_reg <= 0;
		end
		else if (register == 0) begin
			neg_reg <= 0;
			pos_reg <= 0;
			zero_reg <= 1;
		end
		else if (register > 0) begin
			neg_reg <= 0;
			pos_reg <= 1;
			zero_reg <= 0;
		end
	end
end

endmodule
