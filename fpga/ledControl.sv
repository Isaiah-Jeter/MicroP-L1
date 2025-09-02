module ledControl (
    input logic [3:0] s,      // 4 DIP switches [3:0]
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
   
    assign led0 = s[1] ^ s[0];
    assign led1 = s[3] & s[2];

    assign led[2] = toggle;
    assign led[1] = led1;
    assign led[0] = led0;

endmodule

