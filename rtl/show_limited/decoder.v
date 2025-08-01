module decoder(
	input [11:0] bcd_in,
	//output [6:0] seg_out1,
	output [6:0] seg_out2,
	output [6:0] seg_out3,
	output [6:0] seg_out4
	);
	
	//segment7 s1(.bcd(bcd_in[15:12]), .seg(seg_out1));
	segment7 s2(.bcd(bcd_in[11:8]), .seg(seg_out2));
	segment7 s3(.bcd(bcd_in[7:4]), .seg(seg_out3));
	segment7 s4(.bcd(bcd_in[3:0]), .seg(seg_out4));

endmodule
