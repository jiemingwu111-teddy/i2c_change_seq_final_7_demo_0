library verilog;
use verilog.vl_types.all;
entity temp_cal is
    generic(
        SYS_CLK_FREQ    : vl_logic_vector(0 to 25) := (Hi1, Hi0, Hi1, Hi1, Hi1, Hi1, Hi1, Hi0, Hi1, Hi0, Hi1, Hi1, Hi1, Hi1, Hi0, Hi0, Hi0, Hi0, Hi1, Hi0, Hi0, Hi0, Hi0, Hi0, Hi0, Hi0);
        SCL_FREQ        : vl_logic_vector(0 to 17) := (Hi1, Hi1, Hi1, Hi1, Hi0, Hi1, Hi0, Hi0, Hi0, Hi0, Hi1, Hi0, Hi0, Hi1, Hi0, Hi0, Hi0, Hi0);
        CNT_CLK_MAX     : vl_notype;
        CAL_DATA_NUM    : vl_logic_vector(0 to 7) := (Hi0, Hi0, Hi0, Hi1, Hi0, Hi1, Hi1, Hi0);
        CAL_DATA_R_NUM  : vl_logic_vector(0 to 7) := (Hi0, Hi0, Hi0, Hi0, Hi0, Hi1, Hi0, Hi0);
        CAL_DATA_SRAM_ADDR_1: vl_logic_vector(0 to 4) := (Hi0, Hi0, Hi1, Hi1, Hi0);
        CAL_DATA_SRAM_ADDR_2: vl_logic_vector(0 to 4) := (Hi0, Hi0, Hi1, Hi0, Hi1);
        CAL_DATA_SRAM_ADDR_3: vl_logic_vector(0 to 4) := (Hi0, Hi1, Hi0, Hi1, Hi0);
        CAL_DATA_SRAM_ADDR_4: vl_logic_vector(0 to 4) := (Hi0, Hi1, Hi0, Hi1, Hi1);
        CNT_READ_WAIT_MAX: vl_logic_vector(0 to 7) := (Hi0, Hi1, Hi1, Hi0, Hi0, Hi1, Hi0, Hi0);
        IDLE            : vl_logic_vector(0 to 2) := (Hi0, Hi0, Hi0);
        \WAIT\          : vl_logic_vector(0 to 2) := (Hi0, Hi0, Hi1);
        RE_READ         : vl_logic_vector(0 to 2) := (Hi0, Hi1, Hi0);
        STOP            : vl_logic_vector(0 to 2) := (Hi0, Hi1, Hi1);
        WAIT_RD         : vl_logic_vector(0 to 2) := (Hi1, Hi0, Hi0)
    );
    port(
        sys_clk         : in     vl_logic;
        sys_rst_n       : in     vl_logic;
        fifo_rd_en_in   : in     vl_logic;
        data_8bits      : in     vl_logic_vector(7 downto 0);
        inpt_temp_data  : in     vl_logic_vector(15 downto 0);
        work            : in     vl_logic;
        real_temp_out   : out    vl_logic_vector(11 downto 0)
    );
    attribute mti_svvh_generic_type : integer;
    attribute mti_svvh_generic_type of SYS_CLK_FREQ : constant is 1;
    attribute mti_svvh_generic_type of SCL_FREQ : constant is 1;
    attribute mti_svvh_generic_type of CNT_CLK_MAX : constant is 3;
    attribute mti_svvh_generic_type of CAL_DATA_NUM : constant is 1;
    attribute mti_svvh_generic_type of CAL_DATA_R_NUM : constant is 1;
    attribute mti_svvh_generic_type of CAL_DATA_SRAM_ADDR_1 : constant is 1;
    attribute mti_svvh_generic_type of CAL_DATA_SRAM_ADDR_2 : constant is 1;
    attribute mti_svvh_generic_type of CAL_DATA_SRAM_ADDR_3 : constant is 1;
    attribute mti_svvh_generic_type of CAL_DATA_SRAM_ADDR_4 : constant is 1;
    attribute mti_svvh_generic_type of CNT_READ_WAIT_MAX : constant is 1;
    attribute mti_svvh_generic_type of IDLE : constant is 1;
    attribute mti_svvh_generic_type of \WAIT\ : constant is 1;
    attribute mti_svvh_generic_type of RE_READ : constant is 1;
    attribute mti_svvh_generic_type of STOP : constant is 1;
    attribute mti_svvh_generic_type of WAIT_RD : constant is 1;
end temp_cal;
