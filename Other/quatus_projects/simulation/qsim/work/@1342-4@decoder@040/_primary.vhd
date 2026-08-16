library verilog;
use verilog.vl_types.all;
entity \2-4Decoder\ is
    port(
        Q0              : out    vl_logic;
        D               : in     vl_logic_vector(1 downto 0);
        en              : in     vl_logic;
        Q1              : out    vl_logic;
        Q2              : out    vl_logic;
        Q3              : out    vl_logic
    );
end \2-4Decoder\;
