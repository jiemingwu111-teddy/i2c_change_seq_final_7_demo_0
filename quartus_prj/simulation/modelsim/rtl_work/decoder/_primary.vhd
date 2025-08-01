library verilog;
use verilog.vl_types.all;
entity decoder is
    port(
        bcd_in          : in     vl_logic_vector(11 downto 0);
        seg_out2        : out    vl_logic_vector(6 downto 0);
        seg_out3        : out    vl_logic_vector(6 downto 0);
        seg_out4        : out    vl_logic_vector(6 downto 0)
    );
end decoder;
