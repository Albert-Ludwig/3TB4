//One bit data width D flip flop 
module D_flip_flop(input clk,input d, output reg q);
	always @(posedge clk) begin
		q <= d;
	end
endmodule

//one bit data width D flip-flop with active low synchronous reset
module D_flip_flop_reset(input clk,input d, output reg q,input reset_n);
	always @(posedge clk) begin
		if (!reset_n)
			q <= 1'b0;
		else
			q <= d;
	end 
endmodule

//one bit data width D flip-flop with active low synchronous reset and active low enable
module D_flip_flop_reset_enable(input clk,input d, output reg q,input reset_n,input en_n);
	always @(posedge clk) begin
		 if (!reset_n)
			  q <= 1'b0;
		 else if (!en_n)
			  q <= d;  
	end
endmodule

//a D latch with level sensitive enable control
module D_latch(input d, input en, output reg q);
	always @(*) begin
		if(en)
			q = d;
	end
endmodule

//a 4-to-1 multiplexer
module Multiplexer(input [3:0] in, input [1:0] sel, output reg out);
	always @(*) begin
		case(sel)
			2'b00: out = in[0];
			2'b01: out = in[1];
			2'b10: out = in[2];
			2'b11: out = in[3];
			default: out = 1'b0;
		endcase
	end
endmodule

//a 4-bit counter with reset and enable controls
module Counter(
    input clk,
    input reset_n,
    input en,
    output reg [3:0] q
);
    always @(posedge clk) begin
        if (!reset_n)
            q <= 4'b0000;
        else if (en)
            q <= q + 4'b0001;
        else
            q <= q;  
    end
endmodule


module seven_seg_decoder(input [3:0] x, output [6:0] hex_LEDs);
	reg [6:0] reg_LEDs;
	assign hex_LEDs[0]= x[3]&x[1]&x[0]|x[3]&x[2]&x[1]|~x[3]&x[2]&~x[1]&~x[0]|~x[3]&~x[2]&~x[1]&~x[0];
	assign hex_LEDs[1]= ~x[3]&x[2]&x[0]|x[3]&x[1]&x[0]|x[3]&x[2]&x[0];
	assign hex_LEDs[6:2]=reg_LEDs[6:2];
	always @(*)
	begin
		case (x)
			4'b0000: reg_LEDs[6:2] = 5'b10000; // 0
         4'b0001: reg_LEDs[6:2] = 5'b11110; // 1
         4'b0010: reg_LEDs[6:2] = 5'b01001; // 2
         4'b0011: reg_LEDs[6:2] = 5'b01100; // 3
         4'b0100: reg_LEDs[6:2] = 5'b00110; // 4
         4'b0101: reg_LEDs[6:2] = 5'b00100; // 5
         4'b0110: reg_LEDs[6:2] = 5'b00000; // 6
         4'b0111: reg_LEDs[6:2] = 5'b11110; // 7
         4'b1000: reg_LEDs[6:2] = 5'b00000; // 8
         4'b1001: reg_LEDs[6:2] = 5'b00100; // 9
			4'b1010: reg_LEDs[6:2] = 5'b00010; //10 H
			4'b1011: reg_LEDs[6:2] = 5'b10000; //11 O
			4'b1100: reg_LEDs[6:2] = 5'b10010; //12 N
			4'b1101: reg_LEDs[6:2] = 5'b00000; //13 G
			4'b1110: reg_LEDs[6:2] = 5'b10001; //14 L
			4'b1111: reg_LEDs[6:2] = 5'b11111; //15 off
			default: reg_LEDs[6:2] = 5'b11111;
		endcase
	end
endmodule
