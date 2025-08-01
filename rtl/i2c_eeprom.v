module  i2c_eeprom
        (
            input wire 			    sys_clk,
            input wire 			    sys_rst_n,
            input wire 			    key_start,
            input wire 			    key_stop,

            output wire 			i2c_scl,
            inout wire 				i2c_sda,
            output wire [6:0]		data_out2,
            output wire [6:0]		data_out3,
            output wire [6:0]		data_out4,
            output wire 			sda_out_test,
            output wire 			ack_test,
            output wire 			sda_en_test,
            output wire 			sda_in_test,
            output wire 			test,
            output wire 			test_time,
            output wire             point,
            output wire             led_out
        );

parameter CNT_MAX =  20'd999_999;
parameter CNT_WAIT_MAX = 28'd2_000;

wire            start       ;
wire            stop        ;
wire            i2c_start   ;
wire            wr_en       ;
wire    [7:0]   byte_addr   ;
wire    [7:0]   wr_data     ;
wire            rd_en       ;
wire    [7:0]   fifo_data   ;

wire    [7:0]   rd_data     ;
wire            i2c_end     ;
wire            i2c_clk     ;

wire                write_valid ;
wire                read_valid  ;
wire		[7:0]   reg_addr    ;
wire    	[7:0]   wr_data_out ;
wire    	[7:0]   data_num_out;
wire    	[7:0]   rd_cal_data_num;
wire                rd_num;

wire                rw_end      ;
wire                fifo_rd_en_out;
wire    	[15:0]  fifo_data_2bytes;

wire    	[15:0]  rd_data_2byte;

wire 		[11:0]	T_out;
//wire 				work;

assign point = 1'b0;

key_filter
    #(
        .CNT_MAX(CNT_MAX)
    )
    key_filter_wr
    (
        .sys_clk    (sys_clk),
        .sys_rst_n  (sys_rst_n),
        .key_in     (key_start),

        .key_flag   (start)
    );


key_filter
    #(
        .CNT_MAX(CNT_MAX)
    )
    key_filter_rd
    (
        .sys_clk    (sys_clk    ),
        .sys_rst_n  (sys_rst_n  ),
        .key_in     (key_stop   ),

        .key_flag   (stop)
    );

bmp_ctrl    bmp_ctrl_inst
            (
                .sys_clk         	(sys_clk  ),
                .sys_rst_n       	(sys_rst_n),
                .i2c_clk         	(i2c_clk  ),
                .rw_end          	(rw_end   ),
                .start           	(start    ),
                .stop            	(stop     ),

                .write_valid     	(write_valid  ),
                .read_valid      	(read_valid   ),
                .reg_addr        	(reg_addr     ),
                .wr_data_out     	(wr_data_out  ),
                .data_num_out    	(data_num_out ),
                .rd_cal_data_num	(rd_cal_data_num),
                .rd_num      	   (rd_num),
                .work_out			(work)
            );

i2c_rw_data
    #(
        .CNT_WAIT_MAX(CNT_WAIT_MAX)
    )
    i2c_rw_data_inst
    (
        .sys_clk     (sys_clk),
        .sys_rst_n   (sys_rst_n),
        .rd_data     (rd_data),
        .i2c_end     (i2c_end),
        .i2c_clk     (i2c_clk),

        .wr_valid       (write_valid),
        .rd_valid       (read_valid),
        .reg_addr       (reg_addr),
        .wr_data_input  (wr_data_out),
        .data_num_in    (data_num_out),
        .rd_num         (rd_num),
        .rd_data_2byte  (rd_data_2byte),

        .i2c_start   (i2c_start),
        .wr_en       (wr_en),
        .byte_addr   (byte_addr),
        .wr_data     (wr_data),
        .rd_en       (rd_en),
        .fifo_data   (fifo_data),
        .rw_end      (rw_end),
        .fifo_rd_en_out     (fifo_rd_en_out),
        .fifo_data_2bytes   (fifo_data_2bytes)
    );

i2c_ctrl
    #(
        //.DEVICE_ADDR	    (7'b1110_111) ,
        .SYS_CLK_FREQ	(26'd50_000_000),
        .SCL_FREQ		(18'd250_000)
    )
    i2c_ctrl_inst
    (
        .sys_clk		(sys_clk),
        .sys_rst_n      (sys_rst_n),
        .i2c_start      (i2c_start),
        .wr_en		    (wr_en),
        .byte_addr	    (byte_addr),
        .wr_data		(wr_data),
        .rd_en		    (rd_en),
        .addr_num	    (1'b0),
        .rd_num   		(rd_num),

        .i2c_scl		(i2c_scl),
        .i2c_sda		(i2c_sda),
        .rd_data		(rd_data),
        .rd_data_2byte  (rd_data_2byte),
        .i2c_end		(i2c_end),
        .i2c_clk		(i2c_clk),

        .sda_out_test	(sda_out_test),
        .ack_test		(ack_test),
        .sda_en_test	(sda_en_test),
        .sda_in_test    (sda_in_test),
        .test			(test),
        .test_time		(test_time)
    );

temp_cal temp_cal_inst
         (
             .sys_clk            (sys_clk),
             .sys_rst_n          (sys_rst_n),
             .fifo_rd_en_in      (fifo_rd_en_out),
             .data_8bits         (fifo_data),
             .inpt_temp_data     (fifo_data_2bytes),
             .work				(work),

             .real_temp_out      (T_out),
             .led_out            (led_out)
         );

main_extend main_extend_inst
            (
                .data_in    (T_out),
                //.data_in    (12'd0),

                .data_out2  (data_out2),
                .data_out3  (data_out4),
                .data_out4  (data_out3)
            );



endmodule
