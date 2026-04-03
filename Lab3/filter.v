module filter #(
    parameter TAPS = 101
)(
    input clk,
    input reset,
    input signed [15:0] sample_in,
    output signed [15:0] sample_out
);

    reg signed [15:0] coeffs [TAPS-1:0];
	 
    always @(*)
    begin
        coeffs[0]  = 16'd0;
        coeffs[1]  = 16'd0;
        coeffs[2]  = 16'd0;
        coeffs[3]  = 16'd0;
        coeffs[4]  = 16'd1;
        coeffs[5]  = 16'd0;
        coeffs[6]  = -16'd2;
        coeffs[7]  = 16'd0;
        coeffs[8]  = 16'd4;
        coeffs[9]  = 16'd0;
        coeffs[10] = -16'd9;
        coeffs[11] = 16'd0;
        coeffs[12] = 16'd17;
        coeffs[13] = 16'd0;
        coeffs[14] = -16'd31;
        coeffs[15] = 16'd0;
        coeffs[16] = 16'd52;
        coeffs[17] = 16'd0;
        coeffs[18] = -16'd83;
        coeffs[19] = 16'd0;
        coeffs[20] = 16'd127;
        coeffs[21] = 16'd0;
        coeffs[22] = -16'd187;
        coeffs[23] = 16'd0;
        coeffs[24] = 16'd265;
        coeffs[25] = 16'd0;
        coeffs[26] = -16'd364;
        coeffs[27] = 16'd0;
        coeffs[28] = 16'd485;
        coeffs[29] = 16'd0;
        coeffs[30] = -16'd626;
        coeffs[31] = 16'd0;
        coeffs[32] = 16'd787;
        coeffs[33] = 16'd0;
        coeffs[34] = -16'd962;
        coeffs[35] = 16'd0;
        coeffs[36] = 16'd1147;
        coeffs[37] = 16'd0;
        coeffs[38] = -16'd1333;
        coeffs[39] = 16'd0;
        coeffs[40] = 16'd1512;
        coeffs[41] = 16'd0;
        coeffs[42] = -16'd1675;
        coeffs[43] = 16'd0;
        coeffs[44] = 16'd1813;
        coeffs[45] = 16'd0;
        coeffs[46] = -16'd1918;
        coeffs[47] = 16'd0;
        coeffs[48] = 16'd1984;
        coeffs[49] = 16'd0;
        coeffs[50] = 16'd30762;
        coeffs[51] = 16'd0;
        coeffs[52] = 16'd1984;
        coeffs[53] = 16'd0;
        coeffs[54] = -16'd1918;
        coeffs[55] = 16'd0;
        coeffs[56] = 16'd1813;
        coeffs[57] = 16'd0;
        coeffs[58] = -16'd1675;
        coeffs[59] = 16'd0;
        coeffs[60] = 16'd1512;
        coeffs[61] = 16'd0;
        coeffs[62] = -16'd1333;
        coeffs[63] = 16'd0;
        coeffs[64] = 16'd1147;
        coeffs[65] = 16'd0;
        coeffs[66] = -16'd962;
        coeffs[67] = 16'd0;
        coeffs[68] = 16'd787;
        coeffs[69] = 16'd0;
        coeffs[70] = -16'd626;
        coeffs[71] = 16'd0;
        coeffs[72] = 16'd485;
        coeffs[73] = 16'd0;
        coeffs[74] = -16'd364;
        coeffs[75] = 16'd0;
        coeffs[76] = 16'd265;
        coeffs[77] = 16'd0;
        coeffs[78] = -16'd187;
        coeffs[79] = 16'd0;
        coeffs[80] = 16'd127;
        coeffs[81] = 16'd0;
        coeffs[82] = -16'd83;
        coeffs[83] = 16'd0;
        coeffs[84] = 16'd52;
        coeffs[85] = 16'd0;
        coeffs[86] = -16'd31;
        coeffs[87] = 16'd0;
        coeffs[88] = 16'd17;
        coeffs[89] = 16'd0;
        coeffs[90] = -16'd9;
        coeffs[91] = 16'd0;
        coeffs[92] = 16'd4;
        coeffs[93] = 16'd0;
        coeffs[94] = -16'd2;
        coeffs[95] = 16'd0;
        coeffs[96] = 16'd1;
        coeffs[97] = 16'd0;
        coeffs[98] = 16'd0;
        coeffs[99] = 16'd0;
        coeffs[100] = 16'd0;
    end


    reg signed [15:0] delay_pipeline [TAPS-1:0];
    integer i;

    always @(posedge clk or posedge reset) begin
        if (reset) begin
            for (i = 0; i < TAPS; i = i + 1)
                delay_pipeline[i] <= 16'd0;
        end 
		  else begin
            delay_pipeline[0] <= sample_in;
            for (i = 1; i < TAPS; i = i + 1) begin
                delay_pipeline[i] <= delay_pipeline[i-1];
            end
        end
    end

    wire signed [31:0] prod_bus [TAPS-1:0];
    genvar j;
    generate
        for (j = 0; j < TAPS; j = j + 1) begin : multiply_gen
            multiplier your_mult (
                .dataa(delay_pipeline[j]),
                .datab(coeffs[j]),
                .result(prod_bus[j])
            );
        end
    endgenerate

    reg signed [39:0] accumulator;
    integer k;

    always @(*) begin
        accumulator = 40'd0;
        for (k = 0; k < TAPS; k = k + 1) begin
            accumulator = accumulator + prod_bus[k];
        end
    end

    assign sample_out = accumulator >>> 16;
 

endmodule

