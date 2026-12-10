`timescale 1ns / 1ps
module slot_tb;
 logic CLK100MHZ=0,BTND=0,BTNR=1;
 logic [1:0] SW=2'b01;
 wire [6:0] SEG; wire [7:0] AN; wire DP;
 wire [15:0] LED;
 wire [3:0] VGA_R,VGA_G,VGA_B; wire VGA_HS,VGA_VS;
 always #5 CLK100MHZ=~CLK100MHZ;
 slot_top #(.SPIN_PERIOD(10),.DEBOUNCE_CYCLES(4)) dut(.*);
 initial begin
   repeat(10) @(negedge CLK100MHZ); BTNR=0;
   repeat(10) @(negedge CLK100MHZ);
   if(dut.credits!==14'd100) $fatal(1,"Reset credits incorrect");
   BTND=1;
   repeat(10) @(negedge CLK100MHZ); BTND=0;
   wait(dut.spinning==1); @(negedge CLK100MHZ);
   if(dut.credits!==14'd90) $fatal(1,"Bet deduction incorrect");
   wait(dut.result_ready==1); @(negedge CLK100MHZ);
   if(dut.reel_stopped!==4'b1111) $fatal(1,"Reels did not stop");
   $display("Reels %d %d %d %d credits %d",dut.reel1,dut.reel2,dut.reel3,dut.reel4,dut.credits);
   BTNR=1; repeat(10) @(negedge CLK100MHZ); BTNR=0;
   repeat(10) @(negedge CLK100MHZ);
   if(dut.credits!==14'd100) $fatal(1,"Second reset failed");
   $display("Simulation completed"); $finish;
 end
 initial begin #100000; $fatal(1,"Simulation timed out"); end
endmodule
