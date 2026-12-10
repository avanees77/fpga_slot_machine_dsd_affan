# FPGA Slot Machine — CPE 487 Final Project

<!--
  TEMPLATE. Every "TODO" below is for your group to write in your own words.
  The section order follows the CPE 487 submission rubric; point values are in each heading.
  Delete these comments and the TODO lines as you fill sections in.
-->

**Team:** TODO (names and GitHub usernames)
**Board:** Digilent Nexys A7-100T (`xc7a100tcsg324-1`)
**Language:** SystemVerilog
**Design:** [`nexys-a7/`](nexys-a7/) (top module `slot_top`)

![Project photo](images/TODO-hero-photo.jpg)

## 1. Expected behavior *(10 pts)*

TODO: Describe how the game works from the player's point of view: placing a bet, spinning, payouts and cashing out. The original proposal is in [`docs/original_proposal.md`](docs/original_proposal.md). Reuse it, but update anything that changed.

### Attachments needed

TODO: List the hardware beyond the board, such as the VGA monitor and cable.

### Block diagram

TODO: Show how your modules connect. GitHub renders Mermaid diagrams inside a fenced `mermaid` block. The example below only shows the syntax; replace it with your own design.

```mermaid
flowchart LR
    A[module A] --> B[module B]
```

### Finite state machine

TODO: Draw your game controller's states and transitions. Say what happens in each state and which button or event moves it to the next one. The professor specifically called out FSMs and Boolean logic.

```mermaid
stateDiagram-v2
    [*] --> STATE_1
    STATE_1 --> STATE_2 : event
```

## 2. Inputs and outputs *(10 pts)*

These are the ports of [`nexys-a7/slot_top.sv`](nexys-a7/slot_top.sv), pinned in [`nexys-a7/slot_machine.xdc`](nexys-a7/slot_machine.xdc). Pins are listed from bit 0 up. Fill in the Purpose column.

| Port | Dir | Nexys A7 pin(s) | Board part | Purpose in our design |
| --- | --- | --- | --- | --- |
| `CLK100MHZ` | in | E3 | 100 MHz oscillator | TODO |
| `BTND` | in | P18 | Down button | TODO |
| `BTNR` | in | M17 | Right button | TODO |
| `SW[1:0]` | in | J15, L16 | Slide switches SW0–SW1 | TODO |
| `SEG[6:0]` | out | T10, R10, K16, K13, P15, T11, L18 | 7-segment segments CA–CG (active low) | TODO |
| `DP` | out | H15 | 7-segment decimal point (active low) | TODO |
| `AN[7:0]` | out | J17, J18, T9, J14, P14, T14, K2, U13 | 7-segment digit enables (active low) | TODO |
| `LED[15:0]` | out | H17, K15, J13, N14, R18, V17, U17, U16, V16, T15, U14, T16, V15, V14, V12, V11 | User LEDs LD0–LD15 | TODO |
| `VGA_R[3:0]` | out | A3, B4, C5, A4 | VGA red | TODO |
| `VGA_G[3:0]` | out | C6, A5, B6, A6 | VGA green | TODO |
| `VGA_B[3:0]` | out | B7, C7, D7, D8 | VGA blue | TODO |
| `VGA_HS` | out | B11 | VGA horizontal sync | TODO |
| `VGA_VS` | out | B12 | VGA vertical sync | TODO |

### Ports added compared with the starter code

The rubric asks for at least one new input and one new output compared with the starter code. The starter code's top level (`starter_code/top.v`, Basys 3) had these ports:

| Starter port | Dir | Use in starter code |
| --- | --- | --- |
| `clk` | in | 100 MHz clock |
| `btnR` | in | Reset score when broke |
| `btnD` | in | Spin |
| `sw[1:0]` | in | `sw[0]` shows the score instead of the reels |
| `seg[6:0]` | out | 7-segment segments |
| `an[3:0]` | out | 7-segment digit enables (4 digits) |

TODO: List the inputs and outputs you added, such as VGA and new buttons. For each one, say what changed in the top-level module and in the `.xdc` file.

## 3. Getting it running in Vivado and on the board *(5 pts)*

TODO: Write the steps you actually followed. Include:

1. Creating the project for part `xc7a100tcsg324-1`
2. Adding the eight `.sv` files in `nexys-a7/` as design sources, with `slot_top` as the top module. Don't add `starter_code/` or `sv/`: they reuse the same module names.
3. Adding `nexys-a7/slot_machine.xdc` as the constraints file
4. Running synthesis and implementation, and generating the bitstream
5. Programming the board with Hardware Manager, and connecting the monitor
6. Running the testbench `nexys-a7/sim/slot_tb.sv`

## 4. Images and video *(10 pts)*

TODO: Add photos and a short video of the game running on the board. Put files in `images/` and reference them like the line below, or add a link to a video.

![TODO caption](images/TODO.jpg)

## 5. Modifications *(15 pts)*

**Starting point:** [Ryan Yeo's FPGA-Slot-Machine](https://github.com/ryandc-yeo/FPGA-Slot-Machine). It's Verilog for the Basys 3, with four reels on the 4-digit 7-segment display and one score counter. An unmodified copy is in [`starter_code/`](starter_code/). Our design is in [`nexys-a7/`](nexys-a7/).

TODO: Describe what you changed and added. Cover bugs you fixed in the starter code, new features, and modules you rewrote. A table can help:

| Area | Starter code | Our version | Our files |
| --- | --- | --- | --- |
| TODO | TODO | TODO | TODO |

## 6. Process summary *(10 pts)*

### Who did what

| Team member | GitHub | Responsibilities |
| --- | --- | --- |
| TODO | TODO | TODO |

### Timeline

| Date | Milestone |
| --- | --- |
| 2026-12-03 | Repository created; proposal written; starter code added |
| TODO | TODO |

### Difficulties and how we solved them

TODO

## 7. Credits and AI use

- **Starter code:** Ryan Yeo, [FPGA-Slot-Machine](https://github.com/ryandc-yeo/FPGA-Slot-Machine). See [`starter_code/README.md`](starter_code/README.md).
- **Pin constraints:** Pin assignments in `nexys-a7/slot_machine.xdc` come from Digilent's [Nexys-A7-100T-Master.xdc](https://github.com/Digilent/digilent-xdc/blob/master/Nexys-A7-100T-Master.xdc).
- **Generative AI:** We used Claude (Anthropic) on 2026-12-10 to:
  - review the starter code for bugs, checking the findings with Icarus Verilog and Yosys
  - simulate the `nexys-a7/` and `sv/` designs, render their VGA output, synthesize them with Yosys, and check `nexys-a7/slot_machine.xdc` against Digilent's master file
  - lay out this README's section structure and the `starter_code/README.md` credit note

  Claude did not write the `nexys-a7/` or `sv/` design code.

  TODO: `nexys-a7/README.md` calls that folder an "AI-assisted reference prototype". Say here which tool generated it, when, and what your team changed afterwards. Also list any later AI use.
