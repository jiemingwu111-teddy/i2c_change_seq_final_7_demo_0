library verilog;
use verilog.vl_types.all;
entity bmp_ctrl is
    generic(
        IDLE            : vl_logic_vector(0 to 2) := (Hi0, Hi0, Hi0);
        \START\         : vl_logic_vector(0 to 2) := (Hi0, Hi0, Hi1);
        RD_CAL_DATA     : vl_logic_vector(0 to 2) := (Hi0, Hi1, Hi0);
        WR_CMD          : vl_logic_vector(0 to 2) := (Hi0, Hi1, Hi1);
        \WAIT\          : vl_logic_vector(0 to 2) := (Hi1, Hi0, Hi0);
        RD_TMP          : vl_logic_vector(0 to 2) := (Hi1, Hi0, Hi1);
        \STOP\          : vl_logic_vector(0 to 2) := (Hi1, Hi1, Hi0);
        WAIT_CNT_MAX    : vl_logic_vector(0 to 12) := (Hi1, Hi0, Hi0, Hi0, Hi1, Hi1, Hi0, Hi0, Hi1, Hi0, Hi1, Hi0, Hi0);
        CNT_START_STOP_MAX: vl_logic_vector(0 to 7) := (Hi1, Hi1, Hi0, Hi0, Hi1, Hi0, Hi0, Hi0);
        CNT_START_MAX   : vl_logic_vector(0 to 9) := (Hi1, Hi1, Hi1, Hi1, Hi1, Hi0, Hi1, Hi0, Hi0, Hi0);
        RD_CAL_ADDR     : vl_logic_vector(0 to 7) := (Hi1, Hi0, Hi1, Hi0, Hi1, Hi0, Hi1, Hi0);
        RD_TEM_ADDR     : vl_logic_vector(0 to 7) := (Hi1, Hi1, Hi1, Hi1, Hi0, Hi1, Hi1, Hi0);
        WR_ADDR         : vl_logic_vector(0 to 7) := (Hi1, Hi1, Hi1, Hi1, Hi0, Hi1, Hi0, Hi0);
        WR_DATA_INPUT   : vl_logic_vector(0 to 7) := (Hi0, Hi0, Hi1, Hi0, Hi1, Hi1, Hi1, Hi0);
        WR_DATA_NUM     : vl_logic_vector(0 to 7) := (Hi0, Hi0, Hi0, Hi0, Hi0, Hi0, Hi0, Hi1);
        \RD_CAL_DATA_NUM\: vl_logic_vector(0 to 7) := (Hi0, Hi0, Hi0, Hi1, Hi0, Hi1, Hi1, Hi0);
        RD_TEM_DATA_NUM : vl_logic_vector(0 to 7) := (Hi0, Hi0, Hi0, Hi0, Hi0, Hi0, Hi0, Hi1)
    );
    port(
        sys_clk         : in     vl_logic;
        sys_rst_n       : in     vl_logic;
        i2c_clk         : in     vl_logic;
        rw_end          : in     vl_logic;
        start           : in     vl_logic;
        stop            : in     vl_logic;
        write_valid     : out    vl_logic;
        read_valid      : out    vl_logic;
        reg_addr        : out    vl_logic_vector(7 downto 0);
        wr_data_out     : out    vl_logic_vector(7 downto 0);
        data_num_out    : out    vl_logic_vector(7 downto 0);
        rd_cal_data_num : out    vl_logic_vector(7 downto 0);
        rd_num          : out    vl_logic;
        work_out        : out    vl_logic
    );
    attribute mti_svvh_generic_type : integer;
    attribute mti_svvh_generic_type of IDLE : constant is 1;
    attribute mti_svvh_generic_type of \START\ : constant is 1;
    attribute mti_svvh_generic_type of RD_CAL_DATA : constant is 1;
    attribute mti_svvh_generic_type of WR_CMD : constant is 1;
    attribute mti_svvh_generic_type of \WAIT\ : constant is 1;
    attribute mti_svvh_generic_type of RD_TMP : constant is 1;
    attribute mti_svvh_generic_type of \STOP\ : constant is 1;
    attribute mti_svvh_generic_type of WAIT_CNT_MAX : constant is 1;
    attribute mti_svvh_generic_type of CNT_START_STOP_MAX : constant is 1;
    attribute mti_svvh_generic_type of CNT_START_MAX : constant is 1;
    attribute mti_svvh_generic_type of RD_CAL_ADDR : constant is 1;
    attribute mti_svvh_generic_type of RD_TEM_ADDR : constant is 1;
    attribute mti_svvh_generic_type of WR_ADDR : constant is 1;
    attribute mti_svvh_generic_type of WR_DATA_INPUT : constant is 1;
    attribute mti_svvh_generic_type of WR_DATA_NUM : constant is 1;
    attribute mti_svvh_generic_type of \RD_CAL_DATA_NUM\ : constant is 1;
    attribute mti_svvh_generic_type of RD_TEM_DATA_NUM : constant is 1;
end bmp_ctrl;
