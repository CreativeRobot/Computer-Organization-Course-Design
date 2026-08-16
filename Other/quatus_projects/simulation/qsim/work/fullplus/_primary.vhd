library verilog;
use verilog.vl_types.all;
entity fullplus is
    port(
        S               : out    vl_logic;
        A               : in     vl_logic;
        B               : in     vl_logic;
        Ci              : in     vl_logic;
        Co              : out    vl_logic
    );
end fullplus;
