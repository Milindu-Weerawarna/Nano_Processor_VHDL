library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;
use IEEE.NUMERIC_STD.ALL;

entity TB_Adder_3bit is
end TB_Adder_3bit;

architecture Behavioral of TB_Adder_3bit is

    -- Component Declaration for the Unit Under Test (UUT)
    component Adder_3_Bit
        Port (
            Input  : in  STD_LOGIC_VECTOR (2 downto 0);
            Output : out STD_LOGIC_VECTOR (2 downto 0)
        );
    end component;

    -- Signals to connect to the UUT
    signal Input_tb  : STD_LOGIC_VECTOR(2 downto 0) := "000";
    signal Output_tb : STD_LOGIC_VECTOR(2 downto 0);

begin

    -- Instantiate the Unit Under Test (UUT)
    uut: Adder_3_Bit
        Port map (
            Input  => Input_tb,
            Output => Output_tb
        );

    -- Stimulus process
    stim_proc: process
    begin
        -- Test all 3-bit input values (000 to 111)
        for i in 0 to 7 loop
            Input_tb <= std_logic_vector(to_unsigned(i, 3));
            wait for 100 ns;
            report "Input: " & integer'image(i) & 
                   ", Output: " & integer'image(to_integer(unsigned(Output_tb)));
        end loop;

        wait;
    end process;

end Behavioral;
