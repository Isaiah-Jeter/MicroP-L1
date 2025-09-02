/**
Author: Isaiah Jeter
Contact Info: ijeter@g.hmc.edu
Last Updated: 09/02/25
Summary: Control module for logic LEDs 
*/
module ledControl (
    input logic [3:0] switches,      // 4 DIP switches [3:0]
    output logic [2:0] led       // 3 LED outputs [2:0]
);
	logic int_osc;
    logic [24:0] counter;
	logic toggle;
  
	HSOSC #(.CLKHF_DIV(2'b01)) 
         hf_osc (.CLKHFPU(1'b1), .CLKHFEN(1'b1), .CLKHF(int_osc));
		 
   always_ff @(posedge int_osc) begin
     if(counter >= 25'd19999999)  begin
		 toggle <= ~toggle;
		 counter <= 0;
		 end
     else            counter <= counter + 25'd1;
   end
   
    // LED control logic
    logic led0, led1;
   
    assign led0 = switches[1] ^ switches[0];
    assign led1 = switches[3] & switches[2];

    assign led[2] = toggle;
    assign led[1] = led1;
    assign led[0] = led0;

endmodule
