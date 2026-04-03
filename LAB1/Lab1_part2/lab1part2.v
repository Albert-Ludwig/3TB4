module lab1part2(input [3:0] SW, output [6:0] HEX0);
    seven_seg_decoder u0 (.x(SW),.hex_LEDs(HEX0));
endmodule
