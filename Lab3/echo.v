module echo(
    input clk,               
    input signed [15:0] sample_in,
    output signed [15:0] sample_out
);

    wire signed [15:0] delayed_sample;
    wire signed [15:0] mixed_sample;
    assign mixed_sample = sample_in + (delayed_sample >>> 2);
    shiftregister your_instance_name (
        .clock(clk),
        .shiftin(mixed_sample),
        .shiftout(delayed_sample)
        // .taps() no need 
    );
    assign sample_out = mixed_sample;


endmodule
