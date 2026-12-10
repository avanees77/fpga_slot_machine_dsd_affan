# Nexys A7 SystemVerilog prototype

Independent redesign inspired by the original four-reel Verilog project. No real money is involved.

## Vivado
Create an RTL project for Nexys A7-100T (xc7a100tcsg324-1). Add only rtl/*.sv as Design Sources; set slot_top as top. Add constraints/slot_machine.xdc as Constraints. Add sim/slot_tb.sv as Simulation Sources and use slot_tb as simulation top. Do not mix the original Verilog modules into this project.

Run behavioral simulation, then synthesis, implementation, bitstream generation and hardware programming. This code has not been compiled in Vivado or tested on hardware.

## Controls
BTND: spin; BTNR: reset to 100 credits. Each spin costs 10 credits; four matching symbols award 50 credits. Balance saturates at 9999. Right four seven-segment digits show balance; other digits and decimal point are disabled.

VGA: connect a compatible display. 640x480 at about 59.5 Hz. Four sprites and a color-coded status band (blue ready, amber spinning, green win, red loss or insufficient credits). No text rendering, audio, or adjustable bet in this prototype. LED0 spinning, LED1 win, LED2 result ready, LED3 insufficient credits.

All logic uses the 100 MHz clock with clock enables. Reels stop at approximately 1, 1.5, 2, 2.5 seconds. The shared LFSR is deterministic and not cryptographically secure. VGA game state is not frame-latched, so a transition can briefly tear.

Pin reference: https://github.com/Digilent/digilent-xdc/blob/master/Nexys-A7-100T-Master.xdc
