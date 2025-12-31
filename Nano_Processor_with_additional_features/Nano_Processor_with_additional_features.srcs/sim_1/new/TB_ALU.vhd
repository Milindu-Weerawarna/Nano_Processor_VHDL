library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity TB_ALU is
-- Testbench has no ports
end TB_ALU;

architecture Behavioral of TB_ALU is

    -- Component declaration for ALU
    component ALU is
        port(
            RegA      : in  STD_LOGIC_VECTOR(3 downto 0);
            RegB      : in  STD_LOGIC_VECTOR(3 downto 0);
            Operation : in  STD_LOGIC_VECTOR(2 downto 0);
            Output    : out STD_LOGIC_VECTOR(3 downto 0);
            Overflow  : out STD_LOGIC;
            Zero      : out STD_LOGIC;
            Negative  : out STD_LOGIC;
            equal     : out STD_LOGIC;
            greater   : out STD_LOGIC;
            lesser    : out STD_LOGIC
        );
    end component;

    -- Signals to connect to ALU ports
    signal RegA      : STD_LOGIC_VECTOR(3 downto 0) := (others => '0');
    signal RegB      : STD_LOGIC_VECTOR(3 downto 0) := (others => '0');
    signal Operation : STD_LOGIC_VECTOR(2 downto 0) := (others => '0');
    signal Output_tb    : STD_LOGIC_VECTOR(3 downto 0);
    signal Overflow_tb  : STD_LOGIC;
    signal Zero_tb      : STD_LOGIC;
    signal Negative_tb  : STD_LOGIC;
    signal equal_tb     : STD_LOGIC;
    signal greater_tb   : STD_LOGIC;
    signal lesser_tb    : STD_LOGIC;

begin

    -- Instantiate the ALU
    UUT: ALU
        port map(
            RegA      => RegA,
            RegB      => RegB,
            Operation => Operation,
            Output    => Output_tb,
            Overflow  => Overflow_tb,
            Zero      => Zero_tb,
            Negative  => Negative_tb,
            equal     => equal_tb,
            greater   => greater_tb,
            lesser    => lesser_tb
        );


    -- Stimulus process
    stim_proc: process
    begin

        -- Test ADD operation (Operation = "001")
        -- Test ADD (1): 3 + 4 = 7
               RegA <= "0011"; -- 3
               RegB <= "0100"; -- 4
               Operation <= "001"; -- ADD
               WAIT FOR 50 ns;
       
               -- Test NEG (2): -3 => 1101
               RegA <= "0011"; -- 3
               RegB <= "0000";
               Operation <= "010"; -- NEG
               WAIT FOR 50 ns;
       
               -- Test SUB (3): 6 - 2 = 4
               RegA <= "0110"; -- 6
               RegB <= "0010"; -- 2
               Operation <= "011"; -- SUB
               WAIT FOR 50 ns;
       
               -- Test MUL (4): 2 * 3 = 6
               RegA <= "0010"; -- 2
               RegB <= "0011"; -- 3
               Operation <= "100"; -- MUL
               WAIT FOR 50 ns;
       
               -- Test COMP (5): 6 vs 4 (greater)
               RegA <= "0110"; -- 6
               RegB <= "0100"; -- 4
               Operation <= "101"; -- COMP
               WAIT FOR 50 ns;
       
               -- Test COMP (5): 4 vs 6 (lesser)
               RegA <= "0100";
               RegB <= "0110";
               Operation <= "101";
               WAIT FOR 50 ns;
       
               -- Test COMP (5): 5 vs 5 (equal)
               RegA <= "0101";
               RegB <= "0101";
               Operation <= "101";
               WAIT FOR 50 ns;

        wait;
    end process;

end Behavioral;
