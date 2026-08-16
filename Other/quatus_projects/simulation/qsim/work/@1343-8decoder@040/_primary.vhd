library verilog;
use verilog.vl_types.all;
entity \3-8decoder\ is
    port(
        Q0              : out    vl_logic;
        D               : in     vl_logic_vector(2 downto 0);
        en              : in     vl_logic;
        Q1              : out    vl_logic;
        Q2              : out    vl_logic;
        Q3              : out    vl_logic;
        Q4              : out    vl_logic;
        Q5              : out    vl_logic;
        Q6              : out    vl_logic;
        Q7              : out    vl_logic
    );
end \3-8decoder\;
