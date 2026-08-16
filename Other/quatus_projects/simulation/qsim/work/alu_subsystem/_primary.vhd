library verilog;
use verilog.vl_types.all;
entity alu_subsystem is
    port(
        Q0              : out    vl_logic_vector(7 downto 0);
        CLK             : in     vl_logic;
        WREG            : in     vl_logic;
        Wn              : in     vl_logic_vector(1 downto 0);
        CLRN            : in     vl_logic;
        An              : in     vl_logic_vector(1 downto 0);
        BIMM            : in     vl_logic;
        Bn              : in     vl_logic_vector(1 downto 0);
        IMM             : in     vl_logic_vector(7 downto 0);
        Fn              : in     vl_logic_vector(1 downto 0);
        Op              : in     vl_logic_vector(1 downto 0);
        Q1              : out    vl_logic_vector(7 downto 0);
        Q2              : out    vl_logic_vector(7 downto 0);
        Q3              : out    vl_logic_vector(7 downto 0)
    );
end alu_subsystem;
