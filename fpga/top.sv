module top(
    input logic [3:0] s, 
    output logic [6:0] seg,     
    output logic [2:0] led      
);
	
	segControl segment(s, seg);
	ledControl ledcontroller(s, led);
  
endmodule