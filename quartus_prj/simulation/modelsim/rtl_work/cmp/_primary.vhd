library verilog;
use verilog.vl_types.all;
entity cmp is
    port(
        d_in            : in     vl_logic_vector(3 downto 0);
        d_out           : out    vl_logic_vector(3 downto 0)
    );
end cmp;
