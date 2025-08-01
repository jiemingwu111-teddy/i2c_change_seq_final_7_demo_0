module cmp(

	input [3:0] d_in,
	output [3:0] d_out);
	
	assign d_out = (d_in > 3'd4)? d_in + 2'd3 : d_in;
	//if d_in > 4 : d_in+3
	//else d_in not change

endmodule