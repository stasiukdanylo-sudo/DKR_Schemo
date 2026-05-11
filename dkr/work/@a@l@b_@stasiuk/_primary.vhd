library verilog;
use verilog.vl_types.all;
entity ALB_Stasiuk is
    port(
        R               : in     vl_logic_vector(3 downto 0);
        S               : in     vl_logic_vector(3 downto 0);
        I               : in     vl_logic_vector(1 downto 0);
        CI              : in     vl_logic;
        F               : out    vl_logic_vector(3 downto 0);
        CO              : out    vl_logic;
        VO              : out    vl_logic;
        NO              : out    vl_logic;
        ZO              : out    vl_logic
    );
end ALB_Stasiuk;
