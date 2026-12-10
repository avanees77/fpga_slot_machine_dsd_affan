 `timescale 1ns/1ps
module slot_tb;
 logic clk=0,reset=1,spin_pressed=0,tick=1;
 always #5 clk=~clk;
 logic [31:0] random_value=0;
 logic [1:0] reel1,reel2,reel3,reel4;
 logic spinning,start_round,score_round,result_ready,can_spin,win;
 logic [13:0] credits;
 slot_fsm game(.*);
 scoring balance(.*);
 task automatic spin(input logic [31:0] sample,input integer expected);
   @(negedge clk);random_value=sample;spin_pressed=1;
   @(negedge clk);spin_pressed=0;
   wait(result_ready);@(negedge clk);
   if(credits!==expected) $fatal(1,"Expected %d got %d",expected,credits);
   repeat(5) @(negedge clk);
   if(credits!==expected) $fatal(1,"Repeated scoring");
 endtask
 initial begin
   repeat(2) @(negedge clk);reset=0;
   spin(32'h03030303,140);
   spin(32'h03020100,130);
   repeat(13) begin
     @(negedge clk);random_value=32'h03020100;spin_pressed=1;
     @(negedge clk);spin_pressed=0;
     wait(result_ready);@(negedge clk);
   end
   if(credits!=0||can_spin) $fatal(1,"Credit guard failed");
   @(negedge clk);spin_pressed=1;
   @(negedge clk);spin_pressed=0;
   repeat(60) @(negedge clk);
   if(spinning||credits!=0) $fatal(1,"Accepted invalid spin");
   $display("PASS");$finish;
 end
 initial begin #100000;$fatal(1,"Timeout");end
endmodule
