module lab1part3(
    input CLOCK_50,        
    input [9:0] SW,        
    input [3:0] KEY,       
    output [6:0] HEX0      
);

    wire [3:0] decoder_input; 
    reg [3:0] mux_out;        
    
    
    wire [3:0] cnt_key_out;   
    wire [29:0] cnt_clk_out;  
    
   
    wire reset_sys = KEY[0];

   
    counter #(.WIDTH(4)) key_ctr (
        .clk(KEY[3]),       
        .reset_n(reset_sys), 
        .enable(1'b1), 
        .result(cnt_key_out)
    );

    
    counter #(.WIDTH(30)) clk_ctr (
        .clk(CLOCK_50),
        .reset_n(reset_sys),
        .enable(1'b1),
        .result(cnt_clk_out)
    );

    
    always @(*) begin
        case ({SW[9], SW[8]}) 
            2'b00: mux_out = SW[3:0];             
            2'b01: mux_out = cnt_key_out;          
            2'b10: mux_out = cnt_clk_out[29:26];  
            2'b11: mux_out = 4'b1111;             
        endcase
    end


    seven_seg_decoder u_decoder (
        .x(mux_out),
        .hex_LEDs(HEX0)
    );

endmodule
