module symbol_rom(input logic [1:0] symbol,input logic [3:0] u,v,output logic [11:0] color);
 // 16x16 procedural sprite; each coordinate is enlarged by the renderer.
 integer a,b,c,d;
 always_comb begin
   a=int'(u)-5;b=int'(v)-10;c=int'(u)-11;d=int'(v)-11;
   color=12'hffe;
   case(symbol)
     0: begin
       if((u==7&&v>=2&&v<=8)||(u==9&&v>=2&&v<=9)||(v==2&&u>=7&&u<=12))color=12'h284;
       if(a*a+b*b<=16||c*c+d*d<=16)color=12'hc23;
     end
     1: begin
       if((v>=4&&v<=11&&u>=4&&u<=11)||(v==12&&u>=2&&u<=13)||(v==13&&u>=6&&u<=9)||(v==3&&u>=7&&u<=8))color=12'hda2;
     end
     2: begin
       if((int'(u)>8?int'(u)-8:8-int'(u))+(int'(v)>8?int'(v)-8:8-int'(v))<=7)color=12'h29e;
     end
     3: begin
       if((v>=2&&v<=4&&u>=3&&u<=12)||(v>=4&&v<=13&&int'(u)>=14-int'(v)&&int'(u)<=16-int'(v)))color=12'hc23;
     end
   endcase
 end
endmodule
