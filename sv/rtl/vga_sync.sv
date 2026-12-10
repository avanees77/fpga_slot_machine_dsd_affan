module vga_sync(input logic clk,reset,output logic hsync,vsync,video_on,
 output logic [9:0] x,y);
 logic [1:0] pixel_div;
 always_ff @(posedge clk) begin
   if(reset) begin pixel_div<=0;x<=0;y<=0;end
   else begin
     pixel_div<=pixel_div+1'b1;
     if(pixel_div==3) begin
       if(x==799) begin x<=0;if(y==524)y<=0;else y<=y+1'b1;end
       else x<=x+1'b1;
     end
   end
 end
 assign hsync=!(x>=656&&x<752);
 assign vsync=!(y>=490&&y<492);
 assign video_on=x<640&&y<480;
endmodule
