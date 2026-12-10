module seven_seg_driver(input logic clk,reset,input logic [13:0] credits,
 output logic [6:0] seg,output logic [7:0] an,output logic dp);
 logic [15:0] bcd;
 logic [1:0] index;
 logic tick;
 logic [3:0] digit;
 integer i,j;
 timing #(.PERIOD(100000)) refresh(.clk(clk),.reset(reset),.tick(tick));
 always_ff @(posedge clk) if(reset) index<=0;else if(tick)index<=index+1'b1;
 // Double dabble: binary to four decimal digits.
 always_comb begin
   bcd=0;
   for(i=13;i>=0;i=i-1) begin
     for(j=0;j<4;j=j+1)
       if(bcd[j*4+:4]>=5)bcd[j*4+:4]=bcd[j*4+:4]+4'd3;
     bcd={bcd[14:0],credits[i]};
   end
   digit=bcd[index*4+:4];
   an=8'hff;
   an[index]=0;
   dp=1;
   case(digit)
    0:seg=7'b1000000;1:seg=7'b1111001;2:seg=7'b0100100;
    3:seg=7'b0110000;4:seg=7'b0011001;5:seg=7'b0010010;
    6:seg=7'b0000010;7:seg=7'b1111000;8:seg=7'b0000000;
    9:seg=7'b0010000;default:seg=7'b1111111;
   endcase
 end
endmodule
