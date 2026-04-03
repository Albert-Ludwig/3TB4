module dsp_subsystem (input sample_clock,  input reset, input [1:0] selector, input [15:0] input_sample, 
							output [15:0] output_sample);

	wire [15:0] filter_out;
   wire [15:0] echo_out;
   filter my_filter (
        .clk(sample_clock),
        .reset(reset),
        .sample_in(input_sample),
        .sample_out(filter_out)
    );
    echo my_echo(
        .clk(sample_clock),
        .sample_in(input_sample),
        .sample_out(echo_out)
    );
    Three_to_one_Multiplexer my_3to1Mul(
        .raw_signal(input_sample),
        .filter_signal(filter_out),
        .echo_signal(echo_out),
        .select(selector),
        .out_signal(output_sample)
    );

endmodule
