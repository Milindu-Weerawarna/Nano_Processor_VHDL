----------------------------------------------------------------------------------
-- Testbench for Add_Sub_Unit
----------------------------------------------------------------------------------

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity TB_Add_Sub_Unit is
--  No ports for testbench
end TB_Add_Sub_Unit;

architecture Behavioral of TB_Add_Sub_Unit is

    -- Component declaration for the Unit Under Test (UUT)
    component Add_Sub_Unit
        Port ( RegA : in STD_LOGIC_VECTOR (3 downto 0);
               RegB : in STD_LOGIC_VECTOR (3 downto 0);
               Sel : in STD_LOGIC;
               Output : out STD_LOGIC_VECTOR (3 downto 0);
               Overflow : out STD_LOGIC;
               Zero : out STD_LOGIC;
               Negative: out STD_LOGIC
               );
    end component;

    -- Signals to connect to UUT
    signal RegA : std_logic_vector(3 downto 0) := (others => '0');
    signal RegB : std_logic_vector(3 downto 0) := (others => '0');
    signal Sel : std_logic := '0';
    signal Output : std_logic_vector(3 downto 0);
    signal Overflow : std_logic;
    signal Zero : std_logic;
    signal Negative : std_logic;

begin

    -- Instantiate the Unit Under Test
    uut: Add_Sub_Unit
        port map (
            RegA => RegA,
            RegB => RegB,
            Sel => Sel,
            Output => Output,
            Overflow => Overflow,
            Zero => Zero,
            Negative => Negative
        );

    -- Stimulus process
    stim_proc: process
    begin
        -- Initially disable unit
        Sel <= '0';  -- 0 for addition
        RegA <= "0011";
        RegB <= "0001";
        wait for 50 ns;

        
        -- Test addition: 3 + 5 = 8
        RegA <= "0011"; -- 3
        RegB <= "0101"; -- 5
        Sel <= '0'; -- Add
        wait for 50 ns;

        -- Test subtraction: 7 - 4 = 3
        RegA <= "0111"; -- 7
        RegB <= "0100"; -- 4
        Sel <= '1'; -- Subtract
        wait for 50 ns;

        -- Test subtraction resulting in negative: 4 - 7 = -3 (2's complement)
        RegA <= "0100"; -- 4
        RegB <= "0111"; -- 7
        Sel <= '1'; -- Subtract
        wait for 50 ns;

        -- Test zero output: 5 - 5 = 0
        RegA <= "0101"; -- 5
        RegB <= "0101"; -- 5
        Sel <= '1'; -- Subtract
        wait for 50 ns;

        -- Test overflow: -8 + -8 = -16 (overflow in 4-bit)
        RegA <= "1000"; -- -8
        RegB <= "1000"; -- -8
        Sel <= '0'; -- Add
        wait for 20 ns;

        -- Disable unit
        wait for 20 ns;

        wait;
    end process;

end Behavioral;
