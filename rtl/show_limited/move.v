module move(
	input [27:0] data_in,
	output [27:0] data_out);

	wire [3:0] d_reg_1,d_reg_2,d_reg_3,d_reg_4;

	cmp c1(.d_in(data_in[27:24]),.d_out(d_reg_1));
	cmp c2(.d_in(data_in[23:20]),.d_out(d_reg_2));
	cmp c3(.d_in(data_in[19:16]),.d_out(d_reg_3));
	cmp c4(.d_in(data_in[15:12]),.d_out(d_reg_4));

	wire [27:0] d_reg_all;
	assign d_reg_all = {d_reg_1,d_reg_2,d_reg_3,d_reg_4,data_in[11:0]};
	assign data_out = d_reg_all << 1;

endmodule 