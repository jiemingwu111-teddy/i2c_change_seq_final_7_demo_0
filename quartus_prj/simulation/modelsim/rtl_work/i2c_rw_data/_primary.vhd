library verilog;
use verilog.vl_types.all;
entity i2c_rw_data is
    generic(
        CNT_WR_RD_MAX   : vl_logic_vector(0 to 7) := (Hi1, Hi1, Hi0, Hi0, Hi1, Hi0, Hi0, Hi0);
        CNT_START_MAX   : vl_logic_vector(0 to 15) := (Hi0, Hi0, Hi0, Hi0, Hi1, Hi1, Hi1, Hi1, Hi1, Hi0, Hi1, Hi0, Hi0, Hi0, Hi0, Hi0);
        CNT_WAIT_MAX    : vl_logic_vector(0 to 27) := (Hi0, Hi0, Hi0, Hi0, Hi0, Hi0, Hi0, Hi0, Hi0, Hi0, Hi0, Hi0, Hi0, Hi0, Hi1, Hi0, Hi0, Hi1, Hi1, Hi1, Hi0, Hi0, Hi0, Hi1, Hi0, Hi0, Hi0, Hi0)
    );
    port(
        sys_clk         : in     vl_logic;
        sys_rst_n       : in     vl_logic;
        rd_data         : in     vl_logic_vector(7 downto 0);
        i2c_end         : in     vl_logic;
        i2c_clk         : in     vl_logic;
        wr_valid        : in     vl_logic;
        rd_valid        : in     vl_logic;
        reg_addr        : in     vl_logic_vector(7 downto 0);
        wr_data_input   : in     vl_logic_vector(7 downto 0);
        data_num_in     : in     vl_logic_vector(7 downto 0);
        rd_num          : in     vl_logic;
        rd_data_2byte   : in     vl_logic_vector(15 downto 0);
        i2c_start       : out    vl_logic;
        wr_en           : out    vl_logic;
        byte_addr       : out    vl_logic_vector(7 downto 0);
        wr_data         : out    vl_logic_vector(7 downto 0);
        rd_en           : out    vl_logic;
        fifo_data       : out    vl_logic_vector(7 downto 0);
        rw_end          : out    vl_logic;
        fifo_rd_en_out  : out    vl_logic;
        fifo_data_2bytes: out    vl_logic_vector(15 downto 0)
    );
    attribute mti_svvh_generic_type : integer;
    attribute mti_svvh_generic_type of CNT_WR_RD_MAX : constant is 1;
    attribute mti_svvh_generic_type of CNT_START_MAX : constant is 1;
    attribute mti_svvh_generic_type of CNT_WAIT_MAX : constant is 1;
end i2c_rw_data;
