//*****************************************************************
// Name:    <Your Name>
// Date:    <Term Year>
// File:    onesToDense.v
// Purp:    onesToDense module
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
//    play[1] =
//    play[0] =
//*****************************************************************
module onesToDense (throw, play);

 //input wire a, b, c;

    input wire [2:0] throw;
    output wire [1:0] play;
	 
	 wire r,p,s;
	 
	 assign r = throw[2];
	 assign p = throw[1];
	 assign s = throw[0];
	 
	 assign play[1] = (~r & ~p & ~s) | (~r & ~p & s ) | (~r & p & s) | (r & ~p & s) | (r & p & ~s ) | (r & p & s );

    assign play[0] =(~r & ~p & ~s) | (~r & p & ~s ) | (~r & p & s) | (r & ~p & s) | (r & p & ~s ) | (r & p & s );



endmodule
