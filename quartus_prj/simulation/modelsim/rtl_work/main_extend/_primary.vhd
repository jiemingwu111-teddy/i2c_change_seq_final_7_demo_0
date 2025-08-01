library verilog;
use verilog.vl_types.all;
entity main_extend is
    port(
        data_in         : in     vl_logic_vector(11 downto 0);
        data_out2       : out    vl_logic_vector(6 downto 0);
        data_out3       : out    vl_logic_vector(6 downto 0);
        data_out4       : out    vl_logic_vector(6 downto 0);
        dp              : out    vl_logic
    );
end main_extend;
