LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;

ENTITY TB_Comp_4_bit IS
END TB_Comp_4_bit;

ARCHITECTURE behavior OF TB_Comp_4_bit IS

    -- Component Declaration
    COMPONENT Comp_4_bit
        PORT (
            num1    : IN  STD_LOGIC_VECTOR (3 DOWNTO 0);
            num2    : IN  STD_LOGIC_VECTOR (3 DOWNTO 0);
            En      : IN  STD_LOGIC;
            equal   : OUT STD_LOGIC;
            greater : OUT STD_LOGIC;
            lesser  : OUT STD_LOGIC
        );
    END COMPONENT;

    -- Signals for connection
    SIGNAL num1    : STD_LOGIC_VECTOR (3 DOWNTO 0);
    SIGNAL num2    : STD_LOGIC_VECTOR (3 DOWNTO 0);
    SIGNAL En      : STD_LOGIC := '1';
    SIGNAL equal   : STD_LOGIC;
    SIGNAL greater : STD_LOGIC;
    SIGNAL lesser  : STD_LOGIC;

BEGIN

    -- Instantiate Unit Under Test
    uut: Comp_4_bit
        PORT MAP (
            num1    => num1,
            num2    => num2,
            En      => En,
            equal   => equal,
            greater => greater,
            lesser  => lesser
        );

    -- Test Process
    stim_proc: PROCESS
    BEGIN
        -- Equal test:  0011 vs 0011 (3 vs 3)
        num1 <= "0011"; num2 <= "0011"; WAIT FOR 100 ns;

        -- Greater test:  0100 vs 0011 (4 vs 3)
        num1 <= "0100"; num2 <= "0011"; WAIT FOR 100 ns;

        -- Less test:  0010 vs 0101 (2 vs 5)
        num1 <= "0010"; num2 <= "0101"; WAIT FOR 100 ns;

        -- Signed less test:  1001 vs 0001 (-7 vs 1)
        num1 <= "1001"; num2 <= "0001"; WAIT FOR 100 ns;

        -- Signed greater test: 0110 vs 1110 (6 vs -2)
        num1 <= "0110"; num2 <= "1110"; WAIT FOR 100 ns;

        -- Both negative equal: 1100 vs 1100 (-4 vs -4)
        num1 <= "1100"; num2 <= "1100"; WAIT FOR 100 ns;

        -- Negative vs Negative (less): 1111 vs 1100 (-1 vs -4)
        num1 <= "1100"; num2 <= "1111"; WAIT FOR 100 ns;

        -- Finish simulation
        WAIT;
    END PROCESS;

END behavior;
