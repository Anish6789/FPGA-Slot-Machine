FPGA Slot Machine:

A digital slot machine implemented in Verilog and deployed on an FPGA.
The project uses three seven-segment displays to cycle through values and checks for matching values to determine a pair/jackpot.

Overview:

The system continuously cycles values on three seven-segment displays.
When the game is played, the displayed values are checked to determine how many match.

Features:
- Three seven-segment displays for game output
- Cycling numerical values
- Pair detection when 2 of the displayed values match
- Jackpot detection when all three displayed values match
- Custom datapath and control logic
- Fully implemented in Verilog
- Synthesized and tested on an FPGA

Hardware:
- FPGA development board
- Three seven-segment displays
- Push-button/user input
- FPGA clock
