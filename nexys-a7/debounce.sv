module debounce #(parameter integer DEBOUNCE_CYCLES=1_000_000)(
 input logic clk,reset,button, output logic pressed);
 localparam integer WIDTH=(DEBOUNCE_CYCLES<=1)?1:$clog2(DEBOUNCE_CYCLES);
 (* ASYNC_REG="TRUE" *) logic sync1,sync2;
 logic stable;
 logic [WIDTH-1:0] counter;
 always_ff @(posedge clk) begin
   if(reset) begin sync1<=0; sync2<=0; end
   else begin sync1<=button; sync2<=sync1; end
 end
 always_ff @(posedge clk) begin
   if(reset) begin stable<=0; counter<=0; pressed<=0; end
   else begin
     pressed<=0;
     if(sync2==stable) counter<=0;
     else if(counter==DEBOUNCE_CYCLES-1) begin
       stable<=sync2; counter<=0; pressed<=sync2;
     end else counter<=counter+1'b1;
   end
 end
endmodule
