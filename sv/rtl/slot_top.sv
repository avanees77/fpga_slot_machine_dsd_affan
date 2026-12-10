module slot_top(
 input logic CLK100MHZ,BTND,BTNR,
 output logic [6:0] SEG,output logic [7:0] AN,output logic DP,
 output logic [3:0] LED,
 output logic [3:0] VGA_R,VGA_G,VGA_B,output logic VGA_HS,VGA_VS);
 // Power-on reset and synchronized active-high right button.
 (* ASYNC_REG="TRUE" *) logic [1:0] rst_pipe=2'b11;
 always_ff @(posedge CLK100MHZ)rst_pipe<={rst_pipe[0],BTNR};
 logic reset;
 assign reset=rst_pipe[1];
 logic spin_pressed,tick,spinning,start_round,score_round,result_ready,can_spin,win;
 logic [31:0] random_value;
 logic [13:0] credits;
 logic [1:0] reel1,reel2,reel3,reel4;
 logic [9:0] x,y;
 logic video_on;
 logic [11:0] rgb;
 debounce buttons(.clk(CLK100MHZ),.reset(reset),.button(BTND),.level(),.pressed(spin_pressed));
 timing animation(.clk(CLK100MHZ),.reset(reset||start_round),.tick(tick));
 lfsr random_generator(.clk(CLK100MHZ),.reset(reset),.random_value(random_value));
 slot_fsm game(.clk(CLK100MHZ),.reset(reset),.spin_pressed(spin_pressed),.tick(tick),.can_spin(can_spin),
 .random_value(random_value),.reel1(reel1),.reel2(reel2),.reel3(reel3),.reel4(reel4),
 .spinning(spinning),.start_round(start_round),.score_round(score_round),.result_ready(result_ready));
 scoring balance(.clk(CLK100MHZ),.reset(reset),.start_round(start_round),.score_round(score_round),
 .reel1(reel1),.reel2(reel2),.reel3(reel3),.reel4(reel4),.credits(credits),.can_spin(can_spin),.win(win));
 seven_seg_driver display(.clk(CLK100MHZ),.reset(reset),.credits(credits),.seg(SEG),.an(AN),.dp(DP));
 vga_sync raster(.clk(CLK100MHZ),.reset(reset),.hsync(VGA_HS),.vsync(VGA_VS),.video_on(video_on),.x(x),.y(y));
 vga_renderer graphics(.x(x),.y(y),.video_on(video_on),.reel1(reel1),.reel2(reel2),.reel3(reel3),.reel4(reel4),
 .spinning(spinning),.result_ready(result_ready),.win(win),.can_spin(can_spin),.rgb(rgb));
 assign {VGA_R,VGA_G,VGA_B}=rgb;
 assign LED={~can_spin,result_ready,win,spinning};
endmodule
