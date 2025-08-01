module bmp_ctrl
       (
           input   wire            sys_clk    		,
           input   wire            sys_rst_n  		,
           //input  wire           i2c_end    		,
           input   wire            i2c_clk    		,
           input	wire 			rw_end			,
           input   wire            start           ,
           input   wire            stop            ,

           output  reg         	write_valid		,
           output  reg         	read_valid 		,
           output	reg [7:0]		reg_addr      	,
           output	reg	[7:0]		wr_data_out 	,
           output	reg	[7:0]	    data_num_out 	,
           //output  wire [7:0]      rd_cal_data_num ,
           output  wire            rd_num,
           output 	wire 			work_out
       );

//state parameter
parameter		IDLE		=	3'd00,
           START		=	3'd01,
           RD_CAL_DATA	=	3'd02,
           WR_CMD		=	3'd03,
           WAIT        =   3'd04,
           RD_TMP		=	3'd05,
           STOP		=	3'd06;

//parameter
parameter       WAIT_CNT_MAX    =   13'd4500;
parameter       CNT_START_STOP_MAX   =   8'd200  ;
parameter		CNT_START_MAX	=	10'd1000;

//bmp180 r/w address
parameter   	RD_CAL_ADDR     =   8'hAA;
parameter   	RD_TEM_ADDR     =   8'hF6;
//parameter       RD_TEM_ADDR     =   8'hAA;
parameter   	WR_ADDR        	=   8'hF4;
//bmp180 command
parameter   	WR_DATA_INPUT  	=   8'h2E;
//bmp180 r/w data number
parameter   	WR_DATA_NUM    	=   8'd1;
parameter   	RD_CAL_DATA_NUM    =   8'd22;
parameter       RD_TEM_DATA_NUM    =   8'd1;


reg		[2:0]	state			;
reg             cnt_i2c_clk_en  ;
reg     [1:0]   cnt_i2c_clk 	;
reg				work       	;
reg				start_valid		;
reg				stop_valid		;
reg     [12:0]  cnt_wait        ;
reg     [7:0]   cnt_start		;
reg     [7:0]   cnt_stop        ;
reg     [1:0]   cnt_rw_valid    ;

assign rd_cal_data_num = RD_CAL_DATA_NUM;
assign work_out = work;

//------------cross time domain-------------//
//start_valid
always @(posedge sys_clk or negedge sys_rst_n)
    if(sys_rst_n == 1'b0)
        start_valid <= 1'b0;
    else if(cnt_start == (CNT_START_STOP_MAX - 1'b1))
        start_valid <= 1'b0;
    else if(start == 1'b1)
        start_valid <= 1'b1;

//cnt_start
always @(posedge sys_clk or negedge sys_rst_n)
    if(sys_rst_n == 1'b0)
        cnt_start <= 8'd0;
    else if(start_valid == 1'b0)
        cnt_start <= 8'd0;
    else if(start_valid == 1'b1)
        cnt_start <= cnt_start + 1'b1;

//stop_valid
always @(posedge sys_clk or negedge sys_rst_n)
    if(sys_rst_n == 1'b0)
        stop_valid <= 1'b0;
    else if(cnt_stop == (CNT_START_STOP_MAX - 1'b1))
        stop_valid <= 1'b0;
    else if(stop == 1'b1)
        stop_valid <= 1'b1;

//cnt_stop
always @(posedge sys_clk or negedge sys_rst_n)
    if(sys_rst_n == 1'b0)
        cnt_stop <= 8'd0;
    else if(stop_valid == 1'b0)
        cnt_stop <= 8'd0;
    else if(stop_valid == 1'b1)
        cnt_stop <= cnt_stop + 1'b1;
//------------cross time domain-------------//

//cnt_i2c_clk_en
always@(posedge i2c_clk or negedge sys_rst_n)
    if(sys_rst_n == 1'b0)
        cnt_i2c_clk_en  <=  1'b0;
    else if((state == STOP) && (cnt_i2c_clk == 3))
        cnt_i2c_clk_en  <=  1'b0;
    else if(start_valid == 1'b1)
        cnt_i2c_clk_en  <=  1'b1;

//cnt_i2c_clk
always@(posedge i2c_clk or negedge sys_rst_n)
    if(sys_rst_n == 1'b0)
        cnt_i2c_clk <=  2'd0;
    else if(cnt_i2c_clk_en == 1'b1)
        cnt_i2c_clk <=  cnt_i2c_clk + 1'b1;
    else if(rw_end == 1'b1)
        cnt_i2c_clk <=  2'd0;

//cnt_wait
always@(posedge i2c_clk or negedge sys_rst_n)
    if(sys_rst_n == 1'b0)
        cnt_wait <=  13'd0;
    else if(state == WAIT)
        cnt_wait <= cnt_wait + 1'b1;
    else
        cnt_wait <= 13'd0;

//work
always@(posedge i2c_clk or negedge sys_rst_n)
    if(sys_rst_n == 1'b0)
        work <= 1'b0;
    else if(start_valid == 1'b1)
        work <= 1'b1;
    else if(stop_valid == 1'b1)
        work <= 1'b0;
    else
        work <= work;

//state change
always@(posedge i2c_clk or negedge sys_rst_n)
    if(sys_rst_n == 1'b0)
        state	<=  IDLE;
    else
    case(state)
        IDLE:
            if(start_valid == 1'b1)
                state	<=	START;
            else
                state	<=	state;
        START:
            if(cnt_i2c_clk == 2'd3)
                state	<=	RD_CAL_DATA;
        //state   <=  WR_CMD;
            else
                state	<=	state;
        RD_CAL_DATA:
            if(rw_end == 1'b1)
                state	<=	WR_CMD;
            else
                state	<=	state;
        WR_CMD:
            if(rw_end == 1'b1)
                state	<=	WAIT;
            else if(work == 1'b0)
                state   <=  STOP;
            else
                state 	<=	state;
        WAIT:
            if(cnt_wait == (WAIT_CNT_MAX - 1'b1))
                state   <=  RD_TMP;
            else
                state   <=  state;
        RD_TMP:
            if(rw_end == 1'b1)
                state	<=	WR_CMD;
            else
                state	<=	state;
        STOP:
            if(cnt_i2c_clk == 2'd3)
                state	<=	IDLE;
            else
                state	<=	state;
        default :
            state <= state;
    endcase

//reg_addr
always@(posedge i2c_clk or negedge sys_rst_n)
    if(sys_rst_n == 1'b0)
        reg_addr	<=	8'd0;
    else
    case(state)
        RD_CAL_DATA:
            reg_addr	<=	RD_CAL_ADDR;
        WR_CMD:
            reg_addr	<=	WR_ADDR;
        RD_TMP:
            reg_addr	<=	RD_TEM_ADDR;
        default:
            reg_addr <= 8'd0;
    endcase



//wr_data_out, data_num_out
always@(posedge i2c_clk or negedge sys_rst_n)
    if(sys_rst_n == 1'b0)
    begin
        wr_data_out	<=	8'h00;
        data_num_out <= 8'd0;
    end
    else
    case(state)
        RD_CAL_DATA:
        begin
            wr_data_out	<=	wr_data_out;
            data_num_out <= RD_CAL_DATA_NUM;
        end
        WR_CMD:
        begin
            wr_data_out	<=	WR_DATA_INPUT;
            data_num_out <= WR_DATA_NUM;
        end
        RD_TMP:
        begin
            wr_data_out	<=	8'h00;
            data_num_out <= RD_TEM_DATA_NUM;
        end
        default:
        begin
            wr_data_out	<=	8'h00;
            data_num_out <= 8'd0;
        end
    endcase

//write_valid
always@(posedge i2c_clk or negedge sys_rst_n)
    if(sys_rst_n == 1'b0)
        write_valid <= 1'b0;
    else if ((cnt_rw_valid == 2'd0) && (state == WR_CMD) && ((cnt_i2c_clk == 2'd0) ||  (cnt_i2c_clk == 2'd1)))
        write_valid <= 1'b1;
    else if (cnt_rw_valid >= 2'd1)
        write_valid <= 1'b0;

//read_valid
always@(posedge i2c_clk or negedge sys_rst_n)
    if(sys_rst_n == 1'b0)
        read_valid <= 1'b0;
    else if ((cnt_rw_valid == 2'd0) && (state == RD_CAL_DATA) && ((cnt_i2c_clk == 2'd0) ||  (cnt_i2c_clk == 2'd1)))
        read_valid <= 1'b1;
    else if ((cnt_rw_valid == 2'd0) && (state == RD_TMP) && ((cnt_i2c_clk == 2'd0) ||  (cnt_i2c_clk == 2'd1)))
        read_valid <= 1'b1;
    else if (cnt_rw_valid >= 2'd1)
        read_valid <= 1'b0;


//cnt_rw_valid
always@(posedge i2c_clk or negedge sys_rst_n)
    if(sys_rst_n == 1'b0)
        cnt_rw_valid <= 2'd0;
    else if((read_valid == 1'b1) || (write_valid == 1'b1))
        cnt_rw_valid <= cnt_rw_valid + 1'b1;
    else if(rw_end == 1'b1)
        cnt_rw_valid <= 2'd0;

//rd_num
assign rd_num = (state == RD_CAL_DATA)?1'b0 : 1'b1;


endmodule
