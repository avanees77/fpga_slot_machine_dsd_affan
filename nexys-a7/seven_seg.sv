module seven_seg(input logic clk,reset,input logic [13:0] credits,
 input logic [5:0] bet,output logic [6:0] seg,output logic [7:0] an,output logic dp);
 logic [16:0] refresh_counter;
 logic [2:0] digit_select;
 logic [3:0] digit;
 logic blank;
 always_ff @(posedge clk)
   if(reset) refresh_counter<=0;
   else refresh_counter<=refresh_counter+1'b1;
 assign digit_select=refresh_counter[16:14];
 assign dp=1;
 always_comb begin
   an=8'hff; digit=0; blank=0;
   case(digit_select)
     0: digit=credits%10;
     1: begin digit=(credits/10)%10; blank=credits<10; end
     2: begin digit=(credits/100)%10; blank=credits<100; end
     3: begin digit=(credits/1000)%10; blank=credits<1000; end
     6: digit=bet%10;
     7: begin digit=bet/10; blank=bet<10; end
     default: blank=1;
   endcase
   if(!blank) an[digit_select]=0;
   case(digit)
     0: seg=7'b1000000; 1: seg=7'b1111001;
     2: seg=7'b0100100; 3: seg=7'b0110000;
     4: seg=7'b0011001; 5: seg=7'b0010010;
     6: seg=7'b0000010; 7: seg=7'b1111000;
     8: seg=7'b0000000; 9: seg=7'b0010000;
     default: seg=7'b1111111;
   endcase
   if(blank) seg=7'b1111111;
 end
endmodule
