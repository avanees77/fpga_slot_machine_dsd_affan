module vga_renderer(input logic [9:0] x,y,input logic video_on,
 input logic [1:0] reel1,reel2,reel3,reel4,
 input logic spinning,result_ready,win,can_spin,output logic [11:0] rgb);
 logic [1:0] symbol;
 logic [9:0] local_x,local_y;
 logic inside_reel,inside_sprite;
 logic [11:0] sprite_color;
 always_comb begin
   inside_reel=0;local_x=0;local_y=0;symbol=0;
   if(y>=140&&y<340)begin
     local_y=y-140;
     if(x>=40&&x<160)begin inside_reel=1;local_x=x-40;symbol=reel1;end
     else if(x>=190&&x<310)begin inside_reel=1;local_x=x-190;symbol=reel2;end
     else if(x>=340&&x<460)begin inside_reel=1;local_x=x-340;symbol=reel3;end
     else if(x>=490&&x<610)begin inside_reel=1;local_x=x-490;symbol=reel4;end
   end
 end
 logic [9:0] sprite_x,sprite_y;
 assign sprite_x=local_x-28;
 assign sprite_y=local_y-68;
 assign inside_sprite=inside_reel&&local_x>=28&&local_x<92&&local_y>=68&&local_y<132;
 symbol_rom art(.symbol(symbol),.u(sprite_x[5:2]),.v(sprite_y[5:2]),.color(sprite_color));
 always_comb begin
   rgb=12'h124;
   if(x>=20&&x<620&&y>=35&&y<115)rgb=12'hb83;
   if(inside_reel)begin
     rgb=12'hffe;
     if(local_x<4||local_x>=116||local_y<4||local_y>=196)rgb=12'hb83;
     else if(inside_sprite)rgb=sprite_color;
   end
   // Status band: blue ready, amber spinning, green win, red loss/empty.
   if(x>=120&&x<520&&y>=380&&y<435)begin
     if(spinning)rgb=12'hfa2;
     else if(!can_spin)rgb=12'hc23;
     else if(result_ready)rgb=win?12'h2c6:12'hc23;
     else rgb=12'h38e;
   end
   if(!video_on)rgb=0;
 end
endmodule
