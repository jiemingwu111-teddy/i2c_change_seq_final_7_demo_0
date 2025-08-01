module temp_cal
       (
           input wire					sys_clk			,
           input wire					sys_rst_n		,
           input wire   				fifo_rd_en_in	,
           input wire 		[7:0]		data_8bits		,
           input wire 		[15:0]		inpt_temp_data	,
           input wire 					work 			,

           output wire 	[11:0]		real_temp_out	,
           output wire  				led_out

           //output wire 	[15:0]	cal_data_16bits_test,
           //output wire 				wr_en_test,
           //output wire 	[4:0]		addr_test,
           //output wire 	[1:0]		cnt_i2c_clk_test,
           //output wire 	[7:0]		cnt_rd_data_test,
           //output wire 	[7:0]		cnt_fifo_wait_test,
           //output wire 	[7:0]		cnt_read_wait_test,
           //output wire 	[2:0]		state_test
       );

parameter 	SYS_CLK_FREQ	=	26'd50_000_000;
parameter 	SCL_FREQ		=	18'd250_000;
parameter	CNT_CLK_MAX 	= 	(SYS_CLK_FREQ / SCL_FREQ) >> 2'd3 ;
parameter  	CAL_DATA_NUM 	=  	8'd22;
parameter  	CAL_DATA_R_NUM 	=  	8'd4;
parameter   CAL_DATA_SRAM_ADDR_1  = 5'd6;
parameter   CAL_DATA_SRAM_ADDR_2  = 5'd5;
parameter   CAL_DATA_SRAM_ADDR_3  = 5'd10;
parameter   CAL_DATA_SRAM_ADDR_4  = 5'd11;
parameter   CNT_READ_WAIT_MAX 	=	8'd100;

parameter	IDLE	= 3'd0;
parameter   WAIT 	= 3'd1;
parameter   RE_READ = 3'd2;
parameter   STOP 	= 3'd3;
parameter   WAIT_RD = 3'd4;

reg 				i2c_clk			;
reg 	[7:0]		cnt_clk 		;
reg 	[1:0]		cnt_i2c_clk 	;
reg 				cnt_i2c_clk_en	;
reg 	[7:0]		cnt_fifo_wait	;
reg 	[7:0]		cnt_fifo_rd_en	;
reg		[15:0]		cal_data_16bits	;
wire 	[7:0]		fifo_data 		;
reg 				wr_en			;
reg 				rd_en			;
reg 	[7:0]		cnt_rd_data		;
reg 				cnt_fifo_wait_en;
reg 	[4:0]		addr 			;
wire	[15:0]		cal_data_out 	;
wire 	[15:0]		data_16bits 	;

reg 	[15:0]	AC6;
reg 	[15:0]	AC5;
reg 	[15:0]	MC;
reg 	[15:0]	MD;

wire 	[15:0]	UT;
reg 	[31:0]	cal_in_reg_1;
reg 	[31:0]	cal_in_reg_2;
reg 	[31:0]	cal_in_reg_3;
reg 	[31:0]	cal_in_reg_4;
reg 	[31:0]	X1;
reg 	[31:0]	X2;
reg 	[31:0]	B5;
reg 	[31:0]	T;

wire 				sign;
reg 	[30:0]	data_other;
reg 	[31:0]	data_other_sum;
reg 	[31:0]	out;

reg 	[2:0]		state;

reg 	[7:0]		cnt_read_wait;
reg 	[2:0]		cnt_temp_reg;


assign data_16bits =  cal_data_16bits;
assign fifo_data = data_8bits;
assign UT = inpt_temp_data;
//assign real_temp_out = (work != 1'b0)? T[11:0] : 12'd0;
assign real_temp_out = T[11:0];

//assign cal_data_16bits_test = cal_data_16bits;
//assign wr_en_test = wr_en;
//assign addr_test = addr;
//assign cnt_i2c_clk_test = cnt_i2c_clk;
//assign cnt_rd_data_test = cnt_rd_data;
//assign cnt_fifo_wait_test = cnt_fifo_wait;
//assign cnt_read_wait_test = cnt_read_wait;
//assign state_test = state;

//cnt_clk
always @(posedge sys_clk or negedge sys_rst_n)
    if(sys_rst_n == 1'b0)
        cnt_clk  <= 8'd0;
    else 	if(cnt_clk == CNT_CLK_MAX - 1)
        cnt_clk  <= 8'd0;
else
    cnt_clk <= cnt_clk + 1'b1;

//i2c_clk
always @(posedge sys_clk or negedge sys_rst_n)
    if(sys_rst_n == 1'b0)
        i2c_clk <= 1'b1;
    else if(cnt_clk == CNT_CLK_MAX - 1)
        i2c_clk <= ~i2c_clk;

//define cnt_i2c_clk
always @(posedge i2c_clk or negedge sys_rst_n)
    if(sys_rst_n == 1'b0)
        cnt_i2c_clk  <= 2'd0;
    else if((cnt_i2c_clk_en == 1'b1) && (state != STOP))
        cnt_i2c_clk <= cnt_i2c_clk + 1'b1;
    else if(!cnt_i2c_clk_en)
        cnt_i2c_clk <= 1'b0;
//enable cnt_i2c_clk
always @(posedge i2c_clk or negedge sys_rst_n)
    if(sys_rst_n == 1'b0)
        cnt_i2c_clk_en  <= 1'b0;
    else if(((cnt_fifo_rd_en == CAL_DATA_NUM) && (cnt_fifo_wait == 8'd3)) || (state == RE_READ))
        cnt_i2c_clk_en  <= 1'b1;
    else if(state == STOP)
        cnt_i2c_clk_en  <= 1'b0;

//define cnt_fifo_wait
always @(posedge i2c_clk or negedge sys_rst_n)
    if(sys_rst_n == 1'b0)
        cnt_fifo_wait  <= 1'b0;
    else if(fifo_rd_en_in == 1'b1)
        cnt_fifo_wait  <= 1'b0;
    else if(cnt_fifo_wait_en == 1'b1)
        cnt_fifo_wait <= cnt_fifo_wait + 1'b1;
    else if(cnt_fifo_wait_en == 1'b0)
        cnt_fifo_wait  <= 1'b0;
//enable cnt_fifo_wait
always @(posedge i2c_clk or negedge sys_rst_n)
    if(sys_rst_n == 1'b0)
        cnt_fifo_wait_en  <= 1'b0;
    else if((fifo_rd_en_in == 1'b1) && (state == IDLE))
        cnt_fifo_wait_en  <= 1'b1;
    else if((cnt_fifo_rd_en == CAL_DATA_NUM) && (cnt_fifo_wait == 8'd2) && (state == IDLE))
        cnt_fifo_wait_en  <= 1'b0;

always @(posedge i2c_clk or negedge sys_rst_n)
    if(sys_rst_n == 1'b0)
        cnt_fifo_rd_en <= 8'd0;
//test <= 1'b0;
    else if((fifo_rd_en_in == 1'b1) && (state == IDLE))
        //test <= 1'b1;
        cnt_fifo_rd_en <= cnt_fifo_rd_en + 1'b1;
    else if(state != IDLE)
        cnt_fifo_rd_en <= 8'd0;

always @(posedge i2c_clk or negedge sys_rst_n)
    if(sys_rst_n == 1'b0)
        cal_data_16bits <= 16'd0;
    else if(cnt_fifo_wait == 2'd0)
    case(cnt_fifo_rd_en)
        1,3,5,7,9,11,13,15,17,19,21:
            cal_data_16bits[15:8] <= fifo_data;
        2,4,6,8,10,12,14,16,18,20,22:
            cal_data_16bits[7:0] <= fifo_data;
        default:
            cal_data_16bits <= 16'd0;
    endcase

//addr
always @(posedge i2c_clk or negedge sys_rst_n)
    if(sys_rst_n == 1'b0)
        addr <= 5'd0;
    else if(fifo_rd_en_in)
    case(cnt_fifo_rd_en)
        1,3,5,7,9,11,13,15,17,19,21:
            addr <= addr + 1'b1;
        default:
            addr <= addr;
    endcase
    else if(((cnt_fifo_rd_en == CAL_DATA_NUM) && (cnt_fifo_wait == 8'd2))
            || ((cnt_i2c_clk == 2'd3) && (cnt_rd_data == CAL_DATA_R_NUM)))
        addr <= 5'd0;
    else if(((state == IDLE) && (cnt_fifo_rd_en == CAL_DATA_NUM) && (cnt_fifo_wait == 8'd3))
            || ((state == WAIT) && (cnt_i2c_clk == 2'd3))
            || ((state == WAIT_RD) && (cnt_i2c_clk == 2'd3) && (cnt_read_wait == (CNT_READ_WAIT_MAX - 1'b1)))
            || ((state == RE_READ) && (cnt_rd_data == 2'd0) && (cnt_i2c_clk == 2'd3)))
        addr <= CAL_DATA_SRAM_ADDR_1;
    else if((cnt_rd_data >= 2'd1) && (cnt_rd_data < (CAL_DATA_R_NUM)) && (cnt_i2c_clk == 2'd3))
    case(cnt_rd_data)
        1:
            addr <= CAL_DATA_SRAM_ADDR_2;
        2:
            addr <= CAL_DATA_SRAM_ADDR_3;
        3:
            addr <= CAL_DATA_SRAM_ADDR_4;
    endcase

//cnt_rd_data
always @(posedge i2c_clk or negedge sys_rst_n)
    if(sys_rst_n == 1'b0)
        cnt_rd_data <= 8'd0;
    else if( ((cnt_fifo_rd_en == CAL_DATA_NUM) && (cnt_fifo_wait == 8'd3))
             || ((state == WAIT) && (cnt_i2c_clk == 2'd3))
             || ((state == WAIT_RD) && (cnt_read_wait == (CNT_READ_WAIT_MAX - 1'b1)) && (cnt_i2c_clk == 2'd3)) )
        cnt_rd_data <= 8'd1;
    else if((state == IDLE) || (state == RE_READ))
        if((cnt_rd_data < (CAL_DATA_R_NUM)) && (cnt_i2c_clk == 8'd3))
            cnt_rd_data <= cnt_rd_data + 1'b1;
        else if((cnt_rd_data == (CAL_DATA_R_NUM)) && (cnt_i2c_clk == 2'd3))
            cnt_rd_data <= 8'd0;

//wr_en
always @(posedge i2c_clk or negedge sys_rst_n)
    if(sys_rst_n == 1'b0)
        wr_en <= 1'b0;
    else if((cnt_fifo_wait == 2'd0) && (cnt_fifo_wait_en == 1'b1))
    case(cnt_fifo_rd_en)
        2,4,6,8,10,12,14,16,18,20,22:
            wr_en <= 1'b1;
        default:
            wr_en <= 1'b0;
    endcase
    else
        wr_en <= 1'b0;

//rd_en
always @(posedge i2c_clk or negedge sys_rst_n)
    if(sys_rst_n == 1'b0)
        rd_en <= 1'b0;
    else if((cnt_i2c_clk == 2'd0) && (cnt_rd_data >= 1'b1) && (cnt_i2c_clk_en == 1'b1))
        rd_en <= 1'b1;
    else
        rd_en <= 1'b0;

//save temp_reg
always @(posedge i2c_clk or negedge sys_rst_n)
    if(sys_rst_n == 1'b0)
    begin
        AC6 <= 16'd0;
        AC5 <= 16'd0;
        MC <= 16'd0;
        MD <= 16'd0;
    end
    else if(cnt_i2c_clk == 2'd0)
    case(cnt_temp_reg)
        1:
            if(cal_data_out)
                AC6 <= cal_data_out;
        2:
            if(cal_data_out)
                AC5 <= cal_data_out;
        3:
            if(cal_data_out)
                MC <= cal_data_out;
        4:
            if(cal_data_out)
                MD <= cal_data_out;
        default:
        begin
            AC6 	<=		AC6 	;
            AC5 	<=		AC5 	;
            MC 	<= 	MC 	;
            MD 	<= 	MD 	;
        end
    endcase

always @(posedge i2c_clk or negedge sys_rst_n)
    if(sys_rst_n == 1'b0)
        cnt_temp_reg <= 3'd0;
    else if((cnt_rd_data >= 1'b1) && (cnt_i2c_clk == 2'd2))
        cnt_temp_reg <= cnt_temp_reg + 1'b1;
    else if((cnt_temp_reg == 3'd4) && (cnt_i2c_clk == 2'd2))
        cnt_temp_reg <= 3'd0;


always@ (*)
begin
    cal_in_reg_1 = 32'd0;
    cal_in_reg_3 = 32'd0;
    cal_in_reg_4 = 32'd0;
    cal_in_reg_1[15:0] = UT - AC6;
    X1 = (cal_in_reg_1 * AC5) >> 4'd15;
    cal_in_reg_3 = {16'hFFFF,MC} << 4'd11;
    cal_in_reg_4 = X1 + {16'd0,MD};
    X2 = out/cal_in_reg_4;
    B5 = X1 - X2;
    T = (B5 + 4'd8) >> 3'd4;
    //T = 32'd0;
end

assign led_out = ((UT >= 16'd28194 ) && (UT <= 16'd29297 ))? 1'b1: 1'b0;
assign sign = cal_in_reg_3[31];

always @(*)
    if (sign == 1)
    begin
        data_other = cal_in_reg_3[30:0];
        data_other_sum = {1'b0,~(data_other)};
        out = data_other_sum +1;
    end
    else
    begin
        data_other = 31'd0;
        data_other_sum = 32'd0;
        out = cal_in_reg_3;
    end

always @(posedge i2c_clk or negedge sys_rst_n)
    if(sys_rst_n == 1'b0)
        state <= IDLE;
    else
    case(state)
        IDLE:
            if((cnt_rd_data == (CAL_DATA_R_NUM)) && (cnt_i2c_clk == 2'd3))
                state <= WAIT;
            else
                state <= state;
        WAIT:
            if(cnt_i2c_clk == 2'd3)
                state <= RE_READ;
            else
                state <= state;
        RE_READ:
            if((cnt_rd_data == (CAL_DATA_R_NUM)) && (cnt_i2c_clk == 2'd3))
                state <= WAIT_RD;
            else
                state <= state;
        WAIT_RD:
            if(cnt_read_wait == (CNT_READ_WAIT_MAX - 1'b1) && (cnt_i2c_clk == 2'd3))
                state <= RE_READ;
            else if(work == 1'b0)
                state <= STOP;
            else
                state <= state;
        STOP:
            if(work == 1'b1)
                state <= RE_READ;
            else
                state <= state;
    endcase

always @(posedge i2c_clk or negedge sys_rst_n)
    if(sys_rst_n == 1'b0)
        cnt_read_wait <= 8'd0;
    else if(((cnt_i2c_clk == 2'd3) && (state == WAIT_RD)) && (cnt_read_wait < (CNT_READ_WAIT_MAX - 1'b1)))
        cnt_read_wait <= cnt_read_wait + 1'b1;
    else if(((cnt_read_wait == (CNT_READ_WAIT_MAX - 1'b1)) && (cnt_i2c_clk == 2'd3)) || (state == STOP))
        cnt_read_wait <= 8'd0;


sram_data	sram_data_inst (
              .address ( addr ),
              .clock ( i2c_clk ),
              .data ( data_16bits ),
              .rden ( rd_en ),
              .wren ( wr_en ),
              .q ( cal_data_out )
          );

endmodule
