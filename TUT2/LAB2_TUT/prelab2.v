module clock_divider(input Clock, Reset_n, output reg clk_ms);
	parameter factor = 50000;
	reg[31:0] countQ;
	always@(posedge Clock, negedge Reset_n)
	begin
		if(!Reset_n) begin
			countQ <= 1'b0;
			clk_ms <= 1'b0;
			end
		else
			begin
				if (countQ < factor/2)
					begin
						countQ <= countQ+1;
						clk_ms <= 1'b0;
					end
				else if(countQ < factor)
					begin
						countQ <= countQ+1;
						clk_ms <= 1'b1;
					end
				else
					begin
						countQ <= 1'b0;
						clk_ms <= 1'b0;
					end
				end
			end
endmodule

module counter(input clk, input reset_n, start_n, stop_n, output reg [19:0] ms_count);
	reg running;
	always@(posedge clk,negedge reset_n) begin
		if(!reset_n) begin
			ms_count <= 1'b0;
			running <= 1'b0;
		end
		else begin 
			if(!start_n) begin
				running <= 1'b1;
			end
			else if(!stop_n) begin
				running <= 1'b0;
			end
			if(running) begin
				ms_count <= ms_count + 1'b1;
			end
		end
	end
endmodule

module hex_to_bcd_converter(
    input wire clk, reset, 
    input wire [19:0] hex_number,
    output [3:0] bcd_digit_0, bcd_digit_1, bcd_digit_2, bcd_digit_3, bcd_digit_4, bcd_digit_5
);

    integer i, k;
    wire [19:0] hex_number1; 
    reg [3:0] bcd_digit [5:0]; 

    assign hex_number1 = hex_number[19:0];
    
    assign bcd_digit_0 = bcd_digit[0];
    assign bcd_digit_1 = bcd_digit[1];
    assign bcd_digit_2 = bcd_digit[2];
    assign bcd_digit_3 = bcd_digit[3];
    assign bcd_digit_4 = bcd_digit[4];
    assign bcd_digit_5 = bcd_digit[5];

    always @ (*)
    begin
        for (k=0; k<=5; k=k+1) 
            bcd_digit[k] = 4'b0000;

        for (i=19; i>=0; i=i-1)
        begin
				
            for (k=5; k>=0; k=k-1)
            begin
                if (bcd_digit[k] >= 5)
                    bcd_digit[k] = bcd_digit[k] + 3;
            end

            for (k=5; k>=1; k=k-1)
            begin
                bcd_digit[k] = bcd_digit[k] << 1;
                bcd_digit[k][0] = bcd_digit[k-1][3];
            end
            bcd_digit[0] = bcd_digit[0] << 1;
            bcd_digit[0][0] = hex_number1[i];
            
        end
    end
endmodule

module lab2tut (
    input CLOCK_50, 
    input [2:0] KEY, 
    output [6:0] HEX0, HEX1, HEX2, HEX3, HEX4, HEX5
);

    wire clk_en; 
    wire [19:0] ms;
    wire [3:0] digit0, digit1, digit2, digit3, digit4, digit5;

    clock_divider #(.factor(50000)) CLK_DIV (
        .Clock(CLOCK_50), 
        .Reset_n(KEY[0]), 
        .clk_ms(clk_en) 
    );

    counter CNT (
        .clk(clk_en), 
        .reset_n(KEY[0]), 
        .start_n(KEY[1]),  
        .stop_n(KEY[2]),  
        .ms_count(ms)
    );

    hex_to_bcd_converter CONV (
        .clk(CLOCK_50), 
        .reset(KEY[0]),
        .hex_number(ms), 
        .bcd_digit_0(digit0),
        .bcd_digit_1(digit1),
        .bcd_digit_2(digit2),
        .bcd_digit_3(digit3),
        .bcd_digit_4(digit4),
        .bcd_digit_5(digit5)
    );

    seven_seg_decoder decoder0(digit0, HEX0);
	 seven_seg_decoder decoder1(digit1, HEX1);
	 seven_seg_decoder decoder2(digit2, HEX2);
	 seven_seg_decoder decoder3(digit3, HEX3);
	 seven_seg_decoder decoder4(digit4, HEX4);
	 seven_seg_decoder decoder5(digit5, HEX5);
endmodule

