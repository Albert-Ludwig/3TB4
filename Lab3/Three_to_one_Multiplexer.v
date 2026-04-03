module Three_to_one_Multiplexer(input [15:0] raw_signal, input [15:0] filter_signal, input [15:0] echo_signal, 
											input [1:0] select, output reg [15:0] out_signal);
	always @(*) begin
		case(select)
			2'b00: out_signal = raw_signal;
			2'b01: out_signal = filter_signal;
			2'b10: out_signal = echo_signal;
			default: out_signal = raw_signal;
		endcase
	end
endmodule

