library verilog;
use verilog.vl_types.all;
entity test_fadd is
    port(
        S               : out    vl_logic;
        A               : in     vl_logic;
        B               : in     vl_logic;
        C               : in     vl_logic;
        Co              : out    vl_logic
    );
end test_fadd;
