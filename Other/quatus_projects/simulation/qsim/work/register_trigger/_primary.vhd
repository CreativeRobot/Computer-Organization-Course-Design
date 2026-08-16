library verilog;
use verilog.vl_types.all;
entity register_trigger is
    port(
        Q               : out    vl_logic_vector(7 downto 0);
        CLRN            : in     vl_logic;
        CLK             : in     vl_logic;
        D               : in     vl_logic_vector(7 downto 0);
        PRN             : in     vl_logic
    );
end register_trigger;
