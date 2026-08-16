library verilog;
use verilog.vl_types.all;
entity selectdevice_4to1_param is
    port(
        Q               : out    vl_logic_vector(7 downto 0);
        sel             : in     vl_logic_vector(1 downto 0);
        A               : in     vl_logic_vector(7 downto 0);
        B               : in     vl_logic_vector(7 downto 0);
        C               : in     vl_logic_vector(7 downto 0);
        D               : in     vl_logic_vector(7 downto 0)
    );
end selectdevice_4to1_param;
