library verilog;
use verilog.vl_types.all;
entity move is
    port(
        data_in         : in     vl_logic_vector(27 downto 0);
        data_out        : out    vl_logic_vector(27 downto 0)
    );
end move;
