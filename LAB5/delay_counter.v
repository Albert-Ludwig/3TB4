module delay_counter (input clk, reset_n, start, enable, input [7:0] delay, output done);

parameter BASIC_PERIOD=20'd500000;   // can change this value to make delay longer
reg[19:0] tick_count;
reg[7:0] timer;

wire tick = (tick_count == BASIC_PERIOD -1);
always @(posedge clk or negedge reset_n) begin
	if(!reset_n) begin
		tick_count <= 20'd0;
	end
	
	else if(enable && !tick) begin
		tick_count <= tick_count + 20'd1;
	end
	
	else begin
		tick_count <= 20'd0;
	end
end

always @(posedge clk or negedge reset_n) begin
	if(!reset_n) begin
		timer <= 8'd0;
	end
	
	else if(start) begin
		timer <= delay;
	end
	
	else if(enable && tick && (timer > 0)) begin
		timer <= timer - 8'd1;
	end
end

assign done = (timer == 0) && enable;

endmodule
