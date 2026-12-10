module debounce #(parameter integer CYCLES=1000000)(
 input logic clk,reset,button, output logic level, pressed);
 localparam integer W=(CYCLES>1)?$clog2(CYCLES):1;
 (* ASYNC_REG="TRUE" *) logic sync1,sync2;
 logic [W-1:0] count;
 always_ff @(posedge clk) begin
   if(reset) begin sync1<=0;sync2<=0;level<=0;pressed<=0;count<=0;end
   else begin
     sync1<=button;sync2<=sync1;pressed<=0;
     if(sync2==level) count<=0;
     else if(count==CYCLES-1) begin level<=sync2;pressed<=sync2;count<=0;end
     else count<=count+1'b1;
   end
 end
endmodule
