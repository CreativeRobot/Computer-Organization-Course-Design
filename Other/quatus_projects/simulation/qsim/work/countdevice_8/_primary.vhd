library verilog;
use verilog.vl_types.all;
entity countdevice_8 is
    port(
        OVF             : out    vl_logic;
        B               : in     vl_logic;
        A               : in     vl_logic_vector(7 downto 0);
        S               : out    vl_logic_vector(7 downto 0)
    );
end countdevice_8;
