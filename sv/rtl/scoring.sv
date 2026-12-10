module scoring(input logic clk,reset,start_round,score_round,
 input logic [1:0] reel1,reel2,reel3,reel4,
 output logic [13:0] credits,output logic can_spin,win);
 logic all_match;
 assign all_match=(reel1==reel2)&&(reel2==reel3)&&(reel3==reel4);
 assign can_spin=credits>=14'd10;
 always_ff @(posedge clk) begin
   if(reset) begin credits<=100;win<=0;end
   else if(start_round&&can_spin) begin credits<=credits-14'd10;win<=0;end
   else if(score_round) begin
     win<=all_match;
     if(all_match) credits<=(credits>14'd9949)?14'd9999:credits+14'd50;
   end
 end
endmodule
