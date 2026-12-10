module slot_top #(parameter integer SPIN_PERIOD=5_000_000,DEBOUNCE_CYCLES=1_000_000)(
 input logic CLK100MHZ,BTND,BTNR,input logic [1:0] SW,
 output logic [6:0] SEG,output logic [7:0] AN,output logic DP,
 output logic [15:0] LED,output logic [3:0] VGA_R,VGA_G,VGA_B,
 output logic VGA_HS,VGA_VS);
 (* ASYNC_REG="TRUE" *) logic [1:0] reset_sync=2'b11;
 logic reset;
 (* ASYNC_REG="TRUE" *) logic [1:0] sw_sync1,sw_sync2;
 always_ff @(posedge CLK100MHZ) reset_sync<={reset_sync[0],BTNR};
 assign reset=reset_sync[1];
 always_ff @(posedge CLK100MHZ) begin
   if(reset) begin sw_sync1<=0; sw_sync2<=0; end
   else begin sw_sync1<=SW; sw_sync2<=sw_sync1; end
 end
 logic spin_pressed,tick,spinning,start_round,score_round,result_ready,can_spin,win,jackpot;
 logic [31:0] random_value;
 logic [13:0] credits;
 logic [5:0] bet;
 logic [1:0] reel1,reel2,reel3,reel4;
 logic [3:0] reel_stopped;
 debounce #(.DEBOUNCE_CYCLES(DEBOUNCE_CYCLES)) spin_button(
 .clk(CLK100MHZ),.reset(reset),.button(BTND),.pressed(spin_pressed));
 timing #(.PERIOD(SPIN_PERIOD)) reel_timing(.clk(CLK100MHZ),.reset(reset),.tick(tick));
 lfsr random_generator(.clk(CLK100MHZ),.reset(reset),.random_value(random_value));
 slot_fsm game_controller(.clk(CLK100MHZ),.reset(reset),.spin_pressed(spin_pressed),
 .tick(tick),.can_spin(can_spin),.random_value(random_value),
 .reel1(reel1),.reel2(reel2),.reel3(reel3),.reel4(reel4),
 .spinning(spinning),.start_round(start_round),.score_round(score_round),
 .result_ready(result_ready),.reel_stopped(reel_stopped));
 scoring credit_manager(.clk(CLK100MHZ),.reset(reset),.start_round(start_round),
 .score_round(score_round),.bet_select(sw_sync2),.reel1(reel1),.reel2(reel2),
 .reel3(reel3),.reel4(reel4),.credits(credits),.bet(bet),.can_spin(can_spin),.win(win),.jackpot(jackpot));
 seven_seg credit_display(.clk(CLK100MHZ),.reset(reset),.credits(credits),.bet(bet),.seg(SEG),.an(AN),.dp(DP));
 vga_display screen(.clk(CLK100MHZ),.reset(reset),.reel1(reel1),.reel2(reel2),
 .reel3(reel3),.reel4(reel4),.spinning(spinning),.result_ready(result_ready),
 .win(win),.jackpot(jackpot),.can_spin(can_spin),.reel_stopped(reel_stopped),
 .VGA_R(VGA_R),.VGA_G(VGA_G),.VGA_B(VGA_B),.VGA_HS(VGA_HS),.VGA_VS(VGA_VS));
 assign LED[3:0]=reel_stopped;
 assign LED[4]=spinning;
 assign LED[5]=win;
 assign LED[6]=jackpot;
 assign LED[7]=!can_spin;
 assign LED[15:8]=jackpot?8'hff:win?8'haa:8'h00;
endmodule
