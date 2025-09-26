//*****************************************************************
// Name:    <Your Name>
// Date:    <Term Year>
// File:    playToSeven.v
// Purp:    playToSeven module 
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
//------------------------------------------
module playToSeven (pPlay, sevenSeg);

	output reg [6:0] sevenSeg;
    input wire [1:0] pPlay;

    //------------------------------------------------
    // You will need to fill in the missing 15 rows
    //------------------------------------------------

    always @(*)
        case (pPlay)
            2'b00: sevenSeg = 7'b0100011;
				2'b01: sevenSeg = 7'b1000000;
				2'b10: sevenSeg = 7'b0001001;
				2'b11: sevenSeg = 7'b1111111;
        endcase
endmodule
