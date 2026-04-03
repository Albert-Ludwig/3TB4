// This module implements the register file



module regfile (input clk, reset_n, write, input [7:0] data, input [1:0] select0, select1, wr_select,
output reg [7:0] selected0, selected1, output [7:0] delay, position, register0);



// The comment /* synthesis preserve */ after the declaration of a register
// prevents Quartus from optimizing it, so that it can be observed in simulation
// It is important that the comment appear before the semicolon
reg [7:0] reg0 /* synthesis preserve */;
reg [7:0] reg1 /* synthesis preserve */;
reg [7:0] reg2 /* synthesis preserve */;
reg [7:0] reg3 /* synthesis preserve */;
reg [7:0] delay_reg;
reg [7:0] position_reg;
reg [7:0] register0_reg;
assign delay=delay_reg;
assign position= position_reg;
assign register0= register0_reg;



always @(posedge clk) begin
if(reset_n==0) begin
reg0=8'h00;
reg1=8'h00;
reg2=8'h00;
reg3=8'h00;
end



else if(write==1) begin
case (wr_select)
2'b00: reg0=data;
2'b01: reg1=data;
2'b10: reg2=data;
2'b11: reg3=data;
endcase

end
case (select0)
2'b00: selected0 = reg0;
2'b01: selected0 = reg1;
2'b10: selected0 = reg2;
2'b11: selected0 = reg3;
endcase

case (select1)
2'b00: selected1 = reg0;
2'b01: selected1 = reg1;
2'b10: selected1 = reg2;
2'b11: selected1 = reg3;
endcase
position_reg = reg2;
register0_reg = reg0;

delay_reg = reg3;

end



endmodule
