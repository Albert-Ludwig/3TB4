module delay_counter (input clk, reset_n, start, enable, input [7:0] delay, output done);
parameter BASIC_PERIOD=20'd500000;   // can change this value to make delay longer

reg [7:0] internal_register;
reg [19:0] other_counter;
reg [0:0] done_reg;
assign done = done_reg;

always @(posedge clk) begin
	if (!reset_n) begin
		other_counter <= 20'd0;
		internal_register <= 8'b1;
		done_reg <= 1'b0;
	end
	else if (start) begin
		done_reg <= 1'b0;
		internal_register <= delay;
		other_counter <=  20'd0;
	end
	else if (enable) begin
		if (other_counter < BASIC_PERIOD) begin
			other_counter <= other_counter + 20'd1;
		end
		else begin
			internal_register <= internal_register - 8'b1;
			if (internal_register == 8'b1) begin
				done_reg <= 1'b1;
			end
			other_counter <= 20'd1;
		end
	end
	else if (!enable) begin
		other_counter <= 20'b0;
		done_reg <= 1'b0;
	end
end
endmodule
