module vga_display(input logic clk,reset,
 input logic [1:0] reel1,reel2,reel3,reel4,
 input logic spinning,result_ready,win,jackpot,can_spin,
 input logic [3:0] reel_stopped,
 output logic [3:0] VGA_R,VGA_G,VGA_B,output logic VGA_HS,VGA_VS);
 logic [1:0] pixel_div;
 logic [9:0] x,y;
 logic video_on;
 logic [11:0] rgb;
 integer local_x,local_y;
 logic [1:0] symbol;
 logic inside_reel,stopped;
 always_ff @(posedge clk) begin
   if(reset) begin pixel_div<=0; x<=0; y<=0; end
   else begin
     pixel_div<=pixel_div+1'b1;
     if(pixel_div==3) begin
       if(x==799) begin x<=0; if(y==524) y<=0; else y<=y+1'b1; end
       else x<=x+1'b1;
     end
   end
 end
 assign VGA_HS=!(x>=656&&x<752);
 assign VGA_VS=!(y>=490&&y<492);
 assign video_on=x<640&&y<480;
 always_comb begin
   local_x=0; local_y=0; symbol=0; inside_reel=0; stopped=0;
   if(y>=140&&y<340) begin
     local_y=y-140;
     if(x>=40&&x<160) begin local_x=x-40; symbol=reel1; inside_reel=1; stopped=reel_stopped[0]; end
     else if(x>=190&&x<310) begin local_x=x-190; symbol=reel2; inside_reel=1; stopped=reel_stopped[1]; end
     else if(x>=340&&x<460) begin local_x=x-340; symbol=reel3; inside_reel=1; stopped=reel_stopped[2]; end
     else if(x>=490&&x<610) begin local_x=x-490; symbol=reel4; inside_reel=1; stopped=reel_stopped[3]; end
   end
 end
 always_comb begin
   rgb=12'h124;
   if((x>=20&&x<24)||(x>=616&&x<620)||(y>=20&&y<24)||(y>=456&&y<460)) rgb=12'hDA4;
   if(x>=40&&x<600&&y>=40&&y<100) rgb=12'h236;
   if(inside_reel) begin
     rgb=12'hEEE;
     if(local_x<5||local_x>=115||local_y<5||local_y>=195)
       rgb=stopped?12'h2D4:12'hDA4;
     else case(symbol)
       0: begin
         if(((local_x-36)*(local_x-36)+(local_y-120)*(local_y-120)<400)||
            ((local_x-82)*(local_x-82)+(local_y-120)*(local_y-120)<400)) rgb=12'hC22;
         if(local_y>=55&&local_y<110&&local_x>=56&&local_x<=64) rgb=12'h283;
         if(local_y>=55&&local_y<105&&((local_x+local_y>=112&&local_x+local_y<119)||
            (local_x-local_y>=0&&local_x-local_y<7))) rgb=12'h283;
       end
       1: begin
         if(local_x>=30&&local_x<90&&local_y>=70&&local_y<125) rgb=12'hDA2;
         if(local_x>=20&&local_x<100&&local_y>=120&&local_y<140) rgb=12'hDA2;
         if((local_x-60)*(local_x-60)+(local_y-70)*(local_y-70)<900) rgb=12'hDA2;
         if((local_x-60)*(local_x-60)+(local_y-145)*(local_y-145)<100) rgb=12'hA81;
       end
       2: if(local_x+local_y>=110&&local_x-local_y<=10&&local_x+local_y<=210&&local_y-local_x<=90) rgb=12'h2AD;
       3: begin
         if(local_x>=25&&local_x<95&&local_y>=45&&local_y<65) rgb=12'hC22;
         if(local_y>=65&&local_y<155&&2*local_x+local_y>=205&&2*local_x+local_y<245) rgb=12'hC22;
       end
       default: rgb=12'hEEE;
     endcase
   end
   if(x>=140&&x<500&&y>=365&&y<425) begin
     if(jackpot&&result_ready) rgb=12'hFD0;
     else if(win&&result_ready) rgb=12'h2B4;
     else if(spinning) rgb=12'h28F;
     else if(!can_spin) rgb=12'hF22;
     else if(result_ready) rgb=12'hA22;
     else rgb=12'h357;
   end
   if(!video_on) rgb=0;
 end
 assign {VGA_R,VGA_G,VGA_B}=rgb;
endmodule
