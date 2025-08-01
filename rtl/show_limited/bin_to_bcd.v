module bin_to_bcd(

	input [11:0] bin,
	output [11:0] bcd);
	
	wire [23:0] d_reg[12:0];
	assign d_reg[0] = {12'b0,bin};

	move b1(.data_in(d_reg[0]),.data_out(d_reg[1]));
	move b2(.data_in(d_reg[1]),.data_out(d_reg[2]));
	move b3(.data_in(d_reg[2]),.data_out(d_reg[3]));
	move b4(.data_in(d_reg[3]),.data_out(d_reg[4]));

	move b5(.data_in(d_reg[4]),.data_out(d_reg[5]));
	move b6(.data_in(d_reg[5]),.data_out(d_reg[6]));
	move b7(.data_in(d_reg[6]),.data_out(d_reg[7]));
	move b8(.data_in(d_reg[7]),.data_out(d_reg[8]));

	move b9(.data_in(d_reg[8]),.data_out(d_reg[9]));
	move b10(.data_in(d_reg[9]),.data_out(d_reg[10]));
	move b11(.data_in(d_reg[10]),.data_out(d_reg[11]));
	move b12(.data_in(d_reg[11]),.data_out(d_reg[12]));

	assign bcd = d_reg[12][23:12];
	
endmodule
