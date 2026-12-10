module slot_fsm(
 input logic clk,reset,spin_pressed,tick,can_spin,
 input logic [31:0] random_value,
 output logic [1:0] reel1,reel2,reel3,reel4,
 output logic spinning,start_round,score_round,result_ready,
 output logic [3:0] reel_stopped);
 typedef enum logic [1:0] {IDLE,SPINNING,EVALUATE,RESULT} state_t;
 state_t state;
 logic [5:0] timer;
 assign spinning=state==SPINNING;
 assign result_ready=state==RESULT;
 assign score_round=state==EVALUATE;
 assign start_round=(state==IDLE || state==RESULT)&&spin_pressed&&can_spin;
 always_ff @(posedge clk) begin
   if(reset) begin
     state<=IDLE; timer<=0; reel1<=0; reel2<=1; reel3<=2; reel4<=3; reel_stopped<=0;
   end else case(state)
     IDLE,RESULT: if(start_round) begin timer<=0; reel_stopped<=0; state<=SPINNING; end
     SPINNING: if(tick) begin
       timer<=timer+1'b1;
       if(timer<20) reel1<=random_value[1:0];
       if(timer<30) reel2<=random_value[9:8];
       if(timer<40) reel3<=random_value[17:16];
       if(timer<50) reel4<=random_value[25:24];
       if(timer==19) reel_stopped[0]<=1;
       if(timer==29) reel_stopped[1]<=1;
       if(timer==39) reel_stopped[2]<=1;
       if(timer==49) begin reel_stopped[3]<=1; state<=EVALUATE; end
     end
     EVALUATE: state<=RESULT;
     default: state<=IDLE;
   endcase
 end
endmodule
