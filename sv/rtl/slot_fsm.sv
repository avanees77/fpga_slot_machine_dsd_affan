module slot_fsm(input logic clk,reset,spin_pressed,tick,can_spin,
 input logic [31:0] random_value,
 output logic [1:0] reel1,reel2,reel3,reel4,
 output logic spinning,start_round,score_round,result_ready);
 typedef enum logic [1:0] {IDLE,SPINNING,EVALUATE,RESULT} state_t;
 state_t state;
 logic [5:0] timer;
 assign spinning=state==SPINNING;
 assign score_round=state==EVALUATE;
 assign result_ready=state==RESULT;
 assign start_round=(state==IDLE||state==RESULT)&&spin_pressed&&can_spin;
 always_ff @(posedge clk) begin
   if(reset) begin state<=IDLE;timer<=0;reel1<=0;reel2<=0;reel3<=0;reel4<=0;end
   else case(state)
     IDLE,RESULT: if(start_round) begin timer<=0;state<=SPINNING;end
     SPINNING: if(tick) begin
       timer<=timer+1'b1;
       if(timer<20) reel1<=random_value[1:0];
       if(timer<30) reel2<=random_value[9:8];
       if(timer<40) reel3<=random_value[17:16];
       if(timer<50) reel4<=random_value[25:24];
       if(timer==49) state<=EVALUATE;
     end
     EVALUATE: state<=RESULT;
     default: state<=IDLE;
   endcase
 end
endmodule
