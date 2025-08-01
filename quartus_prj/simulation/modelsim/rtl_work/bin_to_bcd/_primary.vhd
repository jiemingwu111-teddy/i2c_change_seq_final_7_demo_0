library verilog;
use verilog.vl_types.all;
entity bin_to_bcd is
    port(
        bin             : in     vl_logic_vector(11 downto 0);
        bcd             : out    vl_logic_vector(11 downto 0)
    );
end bin_to_bcd;
