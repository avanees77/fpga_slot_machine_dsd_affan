module timing #(parameter integer PERIOD=5_000_000)(
 input logic clk,reset, output logic tick);
 localparam integer WIDTH=(PERIOD<=1)?1:$clog2(PERIOD);
 logic [WIDTH-1:0] counter;
 always_ff @(posedge clk) begin
   if(reset) begin counter<=0; tick<=0; end
   else if(counter==PERIOD-1) begin counter<=0; tick<=1; end
   else begin counter<=counter+1'b1; tick<=0; end
 end
endmodule
