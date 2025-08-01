module i2c_ctrl
       #(
           //parameter DEVICE_ADDR	=	7'b1110_111 	,
           parameter SYS_CLK_FREQ	=	26'd50_000_000	,
           parameter SCL_FREQ		=	18'd250_000
       )
       (
           input wire			sys_clk		,
           input wire			sys_rst_n	,
           input wire			i2c_start	,
           input wire			wr_en		,
           input wire	[7:0]	byte_addr	,
           input wire	[7:0]	wr_data		,
           input wire			rd_en		,
           //input wire			addr_num	,
           input wire			rd_num 		,

           //input wire			rd_num		,

           output reg			i2c_scl		,
           inout wire 			i2c_sda		,
           output reg	[7:0]	rd_data		,
           output reg 	[15:0]	rd_data_2byte,
           output reg			i2c_end		,
           output reg			i2c_clk		,
           output wire 			sda_out_test,
           output wire 			ack_test	,
           output wire 			sda_en_test,
           output wire 			sda_in_test,
           output wire 				test,
           output wire 				test_time
       );

localparam	CNT_CLK_MAX = (SYS_CLK_FREQ / SCL_FREQ) >> 2'd3 ;

localparam	IDLE		=	5'd00,
           START		=	5'd01,
           SEND_D_A	=	5'd02,
           ACK_1		=	5'd03,
           SEND_B_L	=	5'd04,
           ACK_3		=	5'd05,
           WR_DATA		=	5'd06,
           ACK_4		=	5'd07,
           START_2		=	5'd08,
           SEND_R_A	=	5'd09,
           ACK_5		=	5'd10,
           RD_DATA		=	5'd11,
           N_ACK		=	5'd12,
           STOP		=	5'd13,
           READ_B_H	=	5'd14,
           ACK_M		=	5'd15;


localparam		DEVICE_ADDR_W	=	8'hEE;
localparam		DEVICE_ADDR_R	=	8'hEF;

//bmp180 r/w address
localparam   	RD_CAL_ADDR     =   8'hAA;
localparam   	RD_TEM_ADDR     =   8'hF6;
localparam   	WR_ADDR        	=   8'hF4;
//bmp180 command
localparam   	WR_DATA_INPUT  	=   8'h2E;
//bmp180 r/w data number
localparam   	WR_DATA_NUM    	=   8'd1;
localparam   	RD_CAL_DATA_NUM    =   8'd22;
localparam       RD_TEM_DATA_NUM    =   8'd01;



wire			sda_in			;
reg			sda_en			;

reg 	[7:0]	cnt_clk 		;
reg 	[4:0]	state 			;
reg 	[1:0]	cnt_i2c_clk 	;
reg 			cnt_i2c_clk_en	;
reg 	[3:0]	cnt_bit			;
reg 			sda_out			;
reg 			ack				;
reg 	[7:0]	rd_data_reg		;
reg 	[15:0]	rd_data_reg_2byte	;



assign	sda_out_test = sda_out;
assign 	ack_test = ack;
assign 	sda_en_test = sda_en;
assign 	sda_in_test = sda_in;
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

//define cnt_i2c_clk_en
always @(posedge i2c_clk or negedge sys_rst_n)
    if(sys_rst_n == 1'b0)
        cnt_i2c_clk_en  <= 1'b0;
    else if((state == STOP) && (cnt_bit == 3'd3) && (cnt_i2c_clk == 2'd3))
        cnt_i2c_clk_en  <= 1'b0;
    else if(i2c_start == 1'b1)
        cnt_i2c_clk_en  <= 1'b1;

//define cnt_i2c_clk
always @(posedge i2c_clk or negedge sys_rst_n)
    if(sys_rst_n == 1'b0)
        cnt_i2c_clk  <= 2'd0;
    else if(cnt_i2c_clk_en == 1'b1)
        cnt_i2c_clk <= cnt_i2c_clk + 1'b1;


//define cnt_bit
always @(posedge i2c_clk or negedge sys_rst_n)
    if(sys_rst_n == 1'b0)
        cnt_bit  <= 3'd0;
    else if((state == IDLE) || (state == START) || (state == ACK_1)
            || (state == ACK_3) || (state == ACK_4)
            || (state == ACK_5)|| (state == START_2) || (state == N_ACK) || (state == ACK_M))
        cnt_bit  <= 3'd0;
    else if((cnt_bit == 3'd7) && (cnt_i2c_clk == 2'd3))
        cnt_bit  <= 3'd0;
    else if((cnt_i2c_clk == 2'd3) && (state != IDLE))
        cnt_bit	 <= cnt_bit + 1'b1;


//define state change
always @(posedge i2c_clk or negedge sys_rst_n)
    if(sys_rst_n == 1'b0)
        state <= IDLE;
    else
    case(state)
        IDLE:
            if(i2c_start == 1'b1)
                state	<=	START;
            else
                state	<=	state;
        START:
            if(cnt_i2c_clk == 2'd3) //***//
                state	<=	SEND_D_A;
            else
                state	<=	state;
        SEND_D_A:
            if((cnt_bit == 3'd7) && (cnt_i2c_clk == 2'd3))
                state	<=	ACK_1;
            else
                state	<=	state;
        ACK_1:
            if((cnt_i2c_clk == 2'd3) && (ack == 1'b0))
                state	<=	SEND_B_L;
        //test <= 1'b0;
            else
                state	<=	state;
        SEND_B_L:
            if((cnt_bit == 3'd7) && (cnt_i2c_clk == 2'd3))
                state	<=	ACK_3;
            else
                state	<=	state;
        ACK_3:
            if((cnt_i2c_clk == 2'd3) && (ack == 1'b0))
            begin
                if(wr_en == 1'b1)
                    state	<=	WR_DATA;
                else if(rd_en == 1'b1)
                    state	<=	START_2;
                else
                    state	<=	state;
            end
            else
                state	<=	state;
        WR_DATA:
            if((cnt_bit == 3'd7) && (cnt_i2c_clk == 2'd3))
                state	<=	ACK_4;
            else
                state	<=	state;
        ACK_4:
            if((cnt_i2c_clk == 2'd3) && (ack == 1'b0))
                state	<=	STOP;
            else
                state	<=	state;
        START_2:
            if(cnt_i2c_clk == 2'd3)
                state	<=	SEND_R_A;
            else
                state	<=	state;
        SEND_R_A:
            if((cnt_bit == 3'd7) && (cnt_i2c_clk == 2'd3))
                state	<=	ACK_5;
            else

                state	<=	state;

        ACK_5:
            if((ack == 1'b0) && (cnt_i2c_clk == 2'd3))
            begin
                if(rd_num == 1'b1)
                    state	<=	READ_B_H;
                else if(rd_num == 1'b0)
                    state	<=	RD_DATA;
            end
            else
                state	<=	state;

        /*
        ACK_5:
        	if((cnt_i2c_clk == 2'd3) && (ack == 1'b0))
        		state	<=	READ_B_H;
        	else
        		state	<=	state;
        */
        READ_B_H:
            if((cnt_bit == 3'd7) && (cnt_i2c_clk == 2'd3))
                state	<=	ACK_M;
            else
                state	<=	state;
        ACK_M:
            if(cnt_i2c_clk == 2'd3)
                state	<=	RD_DATA;
            else
                state	<=	state;
        RD_DATA:
            if((cnt_bit == 3'd7) && (cnt_i2c_clk == 2'd3))
                state	<=	N_ACK;
            else
                state	<=	state;
        N_ACK:
            if(cnt_i2c_clk == 2'd3)
                state	<=	STOP;
            else
                state	<=	state;
        STOP:
            if((cnt_bit == 3'd3) && (cnt_i2c_clk == 2'd3))
                state	<=	IDLE;
            else
                state	<=	state;
        default:
            state	<=	IDLE;
    endcase
/*
assign test = (state == START)? 1'b1 : 1'b0;
*/
assign test_time = ((cnt_bit == 3'd7) && (cnt_i2c_clk == 2'd3))? 1'b1 : 1'b0;
assign test = (rd_num)? 1'b1:1'b0;

//***//

//ack
always@(*)
case (state)
    IDLE,START,SEND_D_A,SEND_B_L,
    WR_DATA,START_2,SEND_R_A,RD_DATA,N_ACK,ACK_M:
        ack = 1'b1;
    ACK_1,ACK_3,ACK_4,ACK_5:
        if (((cnt_i2c_clk == 2'd1) || (cnt_i2c_clk == 2'd2)) && (sda_in == 1'b0))
            if(cnt_i2c_clk == 2'd3)
                ack = 1'b0;
            else
                ack = sda_in;
        else	if (((cnt_i2c_clk == 2'd1) || (cnt_i2c_clk == 2'd2)) && (sda_in == 1'b1))
            if(cnt_i2c_clk <= 2'd3)
                ack = 1'b1;
            else
                ack = 1'b1;
    else
        ack = 1'b0;
    default:
        ack = 1'b1;
endcase


//ack_seq
/*
always @(posedge i2c_clk or negedge sys_rst_n) 
	if(sys_rst_n == 1'b0)
		ack = 1'b1;
	else 	case(state)
		SEND_B_L,SEND_D_A,WR_DATA,SEND_R_A:
			if((cnt_bit == 3'd7) && (cnt_i2c_clk == 2'd3))
				ack <= sda_in;
		ACK_1,ACK_3,ACK_4,ACK_5:
			if(cnt_i2c_clk < 2'd3)
				ack <= sda_in;
			else
				ack <= ack;
		default:ack <= 1'b1;
	endcase
*/

//define sda_out
always @(*)
case (state)
    IDLE:
        sda_out = 1'b1;
    START:
        if(cnt_i2c_clk <= 2'd1)
            sda_out = 1'b1;
        else
            sda_out = 1'b0;
    /*
    START:
    	sda_out = 1'b0;
    */
    SEND_D_A:
        sda_out = DEVICE_ADDR_W[7 - cnt_bit];
    ACK_1:
        sda_out = 1'b1;
    SEND_B_L:
        sda_out = byte_addr[7 - cnt_bit];
    ACK_3:
        sda_out = 1'b1;
    WR_DATA:
        sda_out = WR_DATA_INPUT[7 - cnt_bit];
    ACK_4:
        sda_out = 1'b1;
    START_2:
        if(cnt_i2c_clk <= 2'd1)
            sda_out = 1'b1;
        else
            sda_out = 1'b0;
    SEND_R_A:
        sda_out = DEVICE_ADDR_R[7 - cnt_bit];
    ACK_M:
        sda_out	= 1'b0;
    N_ACK:
        sda_out = 1'b1;
    STOP:
        if((cnt_bit == 3'd0) && (cnt_i2c_clk < 2'd2))
            sda_out = 1'b0;
        else
            sda_out = 1'b1;
    default:
        sda_out = 1'b1;
endcase

//sda_en
/*
assign sda_en = ((state == RD_DATA) || (state == ACK_1)
				|| (state == ACK_3) || (state == ACK_4) || (state == ACK_5))
				? 1'b0 : 1'b1;
*/
always@(*)
case (state)
    RD_DATA,ACK_1,ACK_3,ACK_4,ACK_5,READ_B_H:
        sda_en = 1'b0;
    IDLE,START,SEND_D_A,SEND_B_L,WR_DATA,START_2,SEND_R_A,N_ACK,STOP,ACK_M:
        sda_en = 1'b1;
    default:
        sda_en = 1'b1;
endcase



//sda_in
assign sda_in = i2c_sda;

//define rd_data_reg
always @(posedge i2c_clk or negedge sys_rst_n)
    if(sys_rst_n == 1'b0)
        rd_data_reg <= 8'd0;
    else
    case (state)
        IDLE:
            rd_data_reg <= 8'd0;
        RD_DATA:
            if(cnt_i2c_clk == 2'd1)
                rd_data_reg[7-cnt_bit] <= sda_in;
            else
                rd_data_reg <= rd_data_reg;
        default:
            rd_data_reg <= rd_data_reg;
    endcase

//rd_data_reg_2byte
always @(posedge i2c_clk or negedge sys_rst_n)
    if(sys_rst_n == 1'b0)
        rd_data_reg_2byte <= 16'd0;
    else if(rd_num == 1'b1)
    case (state)
        IDLE:
            rd_data_reg_2byte <= 16'd0;
        READ_B_H:
            if(cnt_i2c_clk == 2'd1)
                rd_data_reg_2byte[15 - cnt_bit] <= sda_in;
            else
                rd_data_reg_2byte <= rd_data_reg_2byte;
        RD_DATA:
            if(cnt_i2c_clk == 2'd1)
                rd_data_reg_2byte[7-cnt_bit] <= sda_in;
            else
                rd_data_reg_2byte <= rd_data_reg_2byte;
        default:
            rd_data_reg_2byte <= rd_data_reg_2byte;
    endcase
//else
//rd_data_reg_2byte <= 16'd0;


//i2c_scl
always @(*)
case (state)
    IDLE:
        i2c_scl <= 1'b1;
    START:
        if(cnt_i2c_clk == 2'd3)
            i2c_scl <= 1'b0;
        else
            i2c_scl <= 1'b1;
    SEND_D_A,ACK_1,SEND_B_L,
    ACK_3,WR_DATA,ACK_4,START_2,SEND_R_A,ACK_5,RD_DATA,N_ACK,
    READ_B_H,ACK_M:
        if((cnt_i2c_clk == 2'd1) || (cnt_i2c_clk == 2'd2))
            i2c_scl <= 1'b1;
        else
            i2c_scl <= 1'b0;
    STOP:
        if((cnt_bit == 3'd0) && (cnt_i2c_clk == 2'd0))
            i2c_scl <= 1'b0;
        else
            i2c_scl <= 1'b1;
    default:
        i2c_scl <= 1'b1;
endcase

//i2c_sda
assign i2c_sda = (sda_en == 1'b1) ? sda_out : 1'bz ;


//i2c_end
always @(posedge i2c_clk or negedge sys_rst_n)
    if(sys_rst_n == 1'b0)
        i2c_end <= 1'b0;
    else if((state == STOP) && (cnt_bit == 3'd3) && (cnt_i2c_clk == 2'd3))
        i2c_end <= 1'b1;
    else
        i2c_end <= 1'b0;

//rd_data
always @(posedge i2c_clk or negedge sys_rst_n)
    if(sys_rst_n == 1'b0)
        rd_data <= 8'd0;
    else if((state == RD_DATA) && (cnt_bit == 3'd7) && (cnt_i2c_clk == 2'd3))
        rd_data <= rd_data_reg;

//rd_data_2byte
always @(posedge i2c_clk or negedge sys_rst_n)
    if(sys_rst_n == 1'b0)
        rd_data_2byte <= 16'd0;
    else if((rd_num == 1'b1) && (state == RD_DATA) && (cnt_bit == 3'd7) && (cnt_i2c_clk == 2'd3))
        rd_data_2byte <= rd_data_reg_2byte;

endmodule
