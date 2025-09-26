//*****************************************************************
// Name:    <Your Name>
// Date:    <Term Year>
// File:    winLoose.v
// Purp:    winLoose module
//
// Assisted by: Christopher Coulston Spring 2020
//
// Academic Integrity Statement: I certify that, while others may have
// assisted me in brain storming, debugging and validating this program,
// the program itself is my own work. I understand that submitting code
// which is the work of other individuals is a violation of the course
// Academic Integrity Policy and may result in a zero credit for the
// assignment, course failure and a report to the Academic Dishonesty
// Board. I also understand that if I knowingly give my original work to
// another individual that it could also result in a zero credit for the
// assignment, course failure and a report to the Academic Dishonesty
// Board.
//
//------------------------------------------
//
//	Active low LEDs on segments
//
//            seg[0]
//		        ------
//	  seg[5]  |      |   seg[1]
//           |      |
//            ------ seg[6]
//   seg[4]  |      |
//           |      |   seg[2]
//            ------
//            seg[3]
//
//
//	button nominally logic 1, when pressed equals 0
//
//*****************************************************************
module winLose(p1Play, p2Play, playButton, sevenSeg);

	input wire [1:0] p1Play; 
	input wire [1:0] p2Play; 
	input wire playButton; 
	output reg [6:0] sevenSeg; 
	always @(*) 
		case({playButton, p1Play, p2Play}) 
		   5'b00000: sevenSeg = 7'b0100001; //rock,rock, draw
		   5'b00001: sevenSeg = 7'b0100100; //rock, paper, 2
			5'b00010: sevenSeg = 7'b1111001; //rock, scissors, 1 
			5'b00011: sevenSeg = 7'b1111001; //rock, invalid, 1 
			5'b00100: sevenSeg = 7'b1111001; //paper,rock, 1 
			5'b00101: sevenSeg = 7'b0100001; //paper, paper, draw 
			5'b00110: sevenSeg = 7'b0100100; //paper, scissors, 2 
			5'b00111: sevenSeg = 7'b1111001; //paper, invalid, 1 
			5'b01000: sevenSeg = 7'b0100100; //scissors, rock, 2 
			5'b01001: sevenSeg = 7'b1111001; //scissors, paper, 1 
			5'b01010: sevenSeg = 7'b0100001; //scissors, scissors, draw 
			5'b01011: sevenSeg = 7'b1111001; //scissors, invalid, 1 
			5'b01100: sevenSeg = 7'b0100100; //invalid, rock, 2 
			5'b01101: sevenSeg = 7'b0100100; //invalid, paper, 2 
			5'b01110: sevenSeg = 7'b0100100; //invalid, scissors, 2 
			5'b01111: sevenSeg = 7'b0100001; //invalid, invalid, draw 
			default: sevenSeg = 7'b1111111;  // blank 
		endcase 
endmodule 
