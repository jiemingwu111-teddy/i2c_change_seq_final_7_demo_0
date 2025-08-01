module main_extend(
	input [11:0]data_in,
	//output [6:0] data_sign,
	//output [6:0] data_out1, //can close
	output [6:0] data_out2,
	output [6:0] data_out3,
	output [6:0] data_out4,
	output dp
	);
	
	wire [11:0] bcd_out;
	//wire [6:0] seg_1;

	//assign data_out1 = seg_1; //can close
	assign dp = 1'b1;

	bin_to_bcd b1 (.bin(data_in),.bcd(bcd_out));
	
	decoder d1
		(.bcd_in(bcd_out),
		//.seg_out1(seg_1),
		.seg_out2(data_out2),
		.seg_out3(data_out3),
		.seg_out4(data_out4));

endmodule