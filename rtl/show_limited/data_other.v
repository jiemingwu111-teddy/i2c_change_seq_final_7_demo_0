module data_other(
	input [10:0] data_in,
	output wire [10:0] data_out,
	output [6:0] sign_seg
	);
	
	wire sign;
	wire [9:0] data_other;
	//reg [9:0] data_reverse;
	reg [10:0] out,data_other_sum;

	assign sign = data_in[10];
	assign data_other = data_in[9:0]; 
	assign data_out = out; 

	sign_segment s_s1(.sign(sign),.sign_seg(sign_seg));
	//assign data_sum = {1'b0,data_other};	
	//assign data_out = (sign == 1)? {1'b1,~(data_other)+1} :data_sum;
	always @(*) begin
		if (sign == 1) begin
			//data_reverse = ~(data_other);
			data_other_sum = {1'b0,~(data_other)};
			out = data_other_sum +1'b0;
		end
		else
			out = data_in;
	end

endmodule
