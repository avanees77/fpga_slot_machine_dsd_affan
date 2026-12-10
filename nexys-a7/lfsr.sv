module lfsr(input logic clk,reset, output logic [31:0] random_value);
 logic feedback;
 assign feedback=random_value[31]^random_value[21]^random_value[1]^random_value[0];
 always_ff @(posedge clk)
   if(reset) random_value<=32'hACE12345;
   else random_value<={random_value[30:0],feedback};
endmodule
