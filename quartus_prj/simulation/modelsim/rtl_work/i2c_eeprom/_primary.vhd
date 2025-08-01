library verilog;
use verilog.vl_types.all;
entity i2c_eeprom is
    generic(
        CNT_MAX         : vl_logic_vector(0 to 19) := (Hi1, Hi1, Hi1, Hi1, Hi0, Hi1, Hi0, Hi0, Hi0, Hi0, Hi1, Hi0, Hi0, Hi0, Hi1, Hi1, Hi1, Hi1, Hi1, Hi1)
    );
    port(
        sys_clk         : in     vl_logic;
        sys_rst_n       : in     vl_logic;
        key_start       : in     vl_logic;
        key_stop        : in     vl_logic;
        i2c_scl         : out    vl_logic;
        i2c_sda         : inout  vl_logic;
        data_out2       : out    vl_logic_vector(6 downto 0);
        data_out3       : out    vl_logic_vector(6 downto 0);
        data_out4       : out    vl_logic_vector(6 downto 0);
        sda_out_test    : out    vl_logic;
        ack_test        : out    vl_logic;
        sda_en_test     : out    vl_logic;
        sda_in_test     : out    vl_logic;
        test            : out    vl_logic;
        test_time       : out    vl_logic
    );
    attribute mti_svvh_generic_type : integer;
    attribute mti_svvh_generic_type of CNT_MAX : constant is 1;
end i2c_eeprom;
