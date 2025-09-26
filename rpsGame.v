//*****************************************************************
// Name:    <Your Name>
// Date:    <Term Year>
// File:    rpsGame.v
// Purp:    rpsGame module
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
//*****************************************************************
module rpsGame(p1Throw, p1SevenSeg, p2Throw, p2SevenSeg, playButton, winLoseSeg);

	input wire [2:0] p1Throw;
	input wire [2:0] p2Throw;
	input wire playButton;
	output wire [6:0] p1SevenSeg;
	output wire [6:0] p2SevenSeg;
	output wire [6:0] winLoseSeg;
	
    onesToDense p1o2d(p1Throw, p1Dense);
	 onesToDense p2o2d(p2Throw, p2Dense);
	 playToSeven p1p27(p1o2d,p1SevenSeg);
	 playToSeven p2p27(p2o2d,p2SevenSeg);
	 winLose(p1o2d,p2o2d,playButton,winLoseSeg);


endmodule
