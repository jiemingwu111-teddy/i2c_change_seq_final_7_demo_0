module i2c_rw_data
       #(
           parameter   CNT_WAIT_MAX    =   28'd10_000
       )
       (
           input   wire            sys_clk     ,
           input   wire            sys_rst_n   ,
           //input   wire            write       , //short pulse to drive write
           //input   wire            read        , //short pulse to drive read
           input   wire    [7:0]   rd_data     ,
           input   wire            i2c_end     ,
           input   wire            i2c_clk     ,

           input   wire            wr_valid    ,
           input   wire            rd_valid    ,
           input   wire    [7:0]   reg_addr     ,
           input   wire    [7:0]   wr_data_input   ,
           input   wire    [7:0]   data_num_in     ,
           input   wire            rd_num          ,
           input   wire    [15:0]  rd_data_2byte   ,


           output  reg             i2c_start   ,
           output  reg             wr_en       ,
           output  reg     [7:0]   byte_addr   ,
           output  reg     [7:0]   wr_data     ,
           output  reg             rd_en       ,
           output  wire    [7:0]   fifo_data   ,
           output  reg             rw_end      ,
           output  wire            fifo_rd_en_out,
           output  wire    [15:0]  fifo_data_2bytes
       );

parameter   CNT_WR_RD_MAX   =   8'd200      ;
parameter   CNT_START_MAX   =   16'd4000    ;
//parameter   CNT_DATA_NUM    =   8'd10       ;
//parameter   CNT_WAIT_MAX    =   28'd10_000 ;

/*
parameter   wr_addr        =   16'h00_5A;
parameter   rd_addr        =   16'h00_5A;
parameter   wr_data_input  =   8'h01;
parameter   wr_data_num    =   8'd1;
parameter   rd_data_num    =   8'd1; 
*/

wire    [7:0]   data_num        ;

//reg             wr_valid        ;
//reg     [7:0]   cnt_wr          ;
//reg             rd_valid        ;
//reg     [7:0]   cnt_rd          ;
reg     [15:0]  cnt_start       ;
reg     [7:0]   cnt_wr_num      ;
reg     [7:0]   cnt_rd_num      ;
reg             fifo_rd_valid   ;
reg             fifo_rd_en      ;
reg     [27:0]  cnt_wait        ;
reg     [7:0]   cnt_rd_fifo_num ;
reg             rw_end_dum      ;
reg             fifo_rd_16bits_valid;
wire    [7:0]   data_num_1;

assign fifo_rd_en_out = fifo_rd_en;

//assign rw_end = 1'b0;

//cnt_start
always @(posedge i2c_clk or negedge sys_rst_n)
    if(sys_rst_n == 1'b0)
        cnt_start <= 16'd0;
    else if((wr_en == 1'b0) && (rd_en == 1'b0))
        cnt_start <= 16'd0;
    else if(cnt_start == CNT_START_MAX - 1'b1)
        cnt_start <= 16'd0;
    else if((wr_en == 1'b1) || (rd_en == 1'b1))
        cnt_start <= cnt_start + 1'b1;

//cnt_wr_num
always @(posedge i2c_clk or negedge sys_rst_n)
    if(sys_rst_n == 1'b0)
        cnt_wr_num <= 8'd0;
    else if(wr_en == 1'b0)
        cnt_wr_num <= 8'd0;
    else if((wr_en == 1'b1) && (i2c_end == 1'b1))
        cnt_wr_num <= cnt_wr_num + 1'b1;

//cnt_rd_num
always @(posedge i2c_clk or negedge sys_rst_n)
    if(sys_rst_n == 1'b0)
        cnt_rd_num <= 8'd0;
    else if(rd_en == 1'b0)
        cnt_rd_num <= 8'd0;
    else if((rd_en == 1'b1) && (i2c_end == 1'b1))
        cnt_rd_num <= cnt_rd_num + 1'b1;

//fifo_rd_valid
always @(posedge i2c_clk or negedge sys_rst_n)
    if(sys_rst_n == 1'b0)
    begin
        fifo_rd_valid <= 1'b0;
        fifo_rd_16bits_valid <= 1'b0;
    end
    else
    case(rd_num)
        1:
            if((cnt_rd_fifo_num == data_num_in) && (cnt_wait == (CNT_WAIT_MAX - 1'b1)))
                fifo_rd_16bits_valid <= 1'b0;
            else if((data_num_1 == data_num_in) && ((data_num_in != 8'd0) || (data_num_1 != 8'd0)))
                fifo_rd_16bits_valid <= 1'b1;
        0:
            if((cnt_rd_fifo_num == data_num_in) && (cnt_wait == (CNT_WAIT_MAX - 1'b1)))
                fifo_rd_valid <= 1'b0;
            else if((data_num == data_num_in) && ((data_num_in != 8'd0) || (data_num_1 != 8'd0)))
                fifo_rd_valid <= 1'b1;
    endcase

//fifo_rd_en
always @(posedge i2c_clk or negedge sys_rst_n)
    if(sys_rst_n == 1'b0)
        fifo_rd_en <= 1'b0;
    else if((cnt_wait == (CNT_WAIT_MAX - 1'b1))
            && (cnt_rd_fifo_num < data_num_in))
        fifo_rd_en <= 1'b1;
    else
        fifo_rd_en <= 1'b0;

//cnt_wait
always @(posedge i2c_clk or negedge sys_rst_n)
    if(sys_rst_n == 1'b0)
        cnt_wait <= 28'd0;
    else if((fifo_rd_valid || fifo_rd_16bits_valid) == 1'b0)
        cnt_wait <= 28'd0;
    else if(cnt_wait == (CNT_WAIT_MAX - 1'b1))
        cnt_wait <= 28'd0;
    else if((fifo_rd_valid || fifo_rd_16bits_valid) == 1'b1)
        cnt_wait <= cnt_wait + 1'b1;

//cnt_rd_fifo_num
always @(posedge i2c_clk or negedge sys_rst_n)
    if(sys_rst_n == 1'b0)
        cnt_rd_fifo_num <= 8'd0;
    else if((fifo_rd_valid || fifo_rd_16bits_valid) == 1'b0)
        cnt_rd_fifo_num <= 8'd0;
    else if(fifo_rd_en == 1'b1)
        cnt_rd_fifo_num <= cnt_rd_fifo_num + 1'b1;
//wr_en
always @(posedge i2c_clk or negedge sys_rst_n)
    if(sys_rst_n == 1'b0)
        wr_en <= 1'b0;
    else if((cnt_wr_num == (data_num_in - 1'b1))
            && (i2c_end == 1'b1) && (wr_en == 1'b1))
        wr_en <= 1'b0;
    else if(wr_valid == 1'b1)
        wr_en <= 1'b1;
//rd_en
always @(posedge i2c_clk or negedge sys_rst_n)
    if(sys_rst_n == 1'b0)
        rd_en <= 1'b0;
    else if((cnt_rd_num == data_num_in - 1'b1)
            && (i2c_end == 1'b1) && (rd_en == 1'b1))
        rd_en <= 1'b0;
    else if(rd_valid == 1'b1)
        rd_en <= 1'b1;

//i2c_start
always @(posedge i2c_clk or negedge sys_rst_n)
    if(sys_rst_n == 1'b0)
        i2c_start <= 1'b0;
    else if(cnt_start == (CNT_START_MAX - 1'b1))
        i2c_start <= 1'b1;
    else
        i2c_start <= 1'b0;

//byte_addr
always @(posedge i2c_clk or negedge sys_rst_n)
    if(sys_rst_n == 1'b0)
        byte_addr <= reg_addr;
    else if((wr_en == 1'b0) && (rd_en == 1'b0))
        byte_addr <= reg_addr;
/*else if(((wr_en == 1'b1) || (rd_en == 1'b1)) && (i2c_end == 1'b1))
    byte_addr <= byte_addr + 1'b1;*/
    else if((wr_en == 1'b1) && (i2c_end == 1'b1))
        byte_addr <= byte_addr + 1'b1;
    else if((rd_en == 1'b1) && (i2c_end == 1'b1))
        byte_addr <= byte_addr + 1'b1;
    else															//
        byte_addr <= byte_addr;								//

//wr_data
always @(posedge i2c_clk or negedge sys_rst_n)
    if(sys_rst_n == 1'b0)
        wr_data <= wr_data_input;
    else if(wr_en == 1'b0)
        wr_data <= wr_data_input;
    else if((wr_en == 1'b1) && (i2c_end == 1'b1))
        wr_data <= wr_data + 1'b1;
/*
else if((wr_en == 1'b1) && (i2c_end == 1'b1))
    wr_data <= wr_data + 1'b1;
*/

//rw_end
always @(posedge i2c_clk or negedge sys_rst_n)
    if(sys_rst_n == 1'b0)
        rw_end <= 1'b0;
    else if((cnt_wr_num == (data_num_in - 1'b1)) && (wr_en == 1'b1) && (i2c_end == 1'b1))
        rw_end <= 1'b1;
    else if((cnt_rd_fifo_num == data_num_in)
            && ((fifo_rd_valid || fifo_rd_16bits_valid) == 1'b1) && (cnt_wait == (CNT_WAIT_MAX - 1'b1)))
        rw_end <= 1'b1;
    else
        rw_end <= 1'b0;

fifo_data   fifo_data_inst
            (
                .clock(i2c_clk),
                .data (rd_data),
                .rdreq (fifo_rd_en),
                .wrreq (i2c_end && rd_en && (rd_num == 1'b0)),
                .q (fifo_data),
                .usedw (data_num)
            );

fifo_data_16bits    fifo_data_16bits_inst
                    (
                        .clock(i2c_clk),
                        .data (rd_data_2byte),
                        .rdreq (fifo_rd_en),
                        .wrreq (i2c_end && rd_en && (rd_num == 1'b1)),
                        .q (fifo_data_2bytes),
                        .usedw (data_num_1)
                    );



endmodule
