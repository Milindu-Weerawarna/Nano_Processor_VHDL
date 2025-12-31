LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;

ENTITY TB_MAIN IS
END TB_MAIN;

ARCHITECTURE behavior OF TB_MAIN IS

    -- Component Declaration for the Unit Under Test (UUT)
    COMPONENT MAIN
        PORT (
            Clk           : IN STD_LOGIC;
            Reset         : IN STD_LOGIC;
            Dis_7Seg      : OUT STD_LOGIC_VECTOR (6 DOWNTO 0);
            LED_Output    : OUT STD_LOGIC_VECTOR (3 DOWNTO 0);
            Anode         : OUT STD_LOGIC_VECTOR (3 DOWNTO 0);
            Zero_Flag     : OUT STD_LOGIC;
            Overflow_Flag : OUT STD_LOGIC;
            Negative_Flag : OUT STD_LOGIC
        );
    END COMPONENT;

    -- Testbench signals
    SIGNAL Clk           : STD_LOGIC := '0';
    SIGNAL Reset         : STD_LOGIC := '1';
    SIGNAL Dis_7Seg      : STD_LOGIC_VECTOR (6 DOWNTO 0);
    SIGNAL LED_Output    : STD_LOGIC_VECTOR (3 DOWNTO 0);
    SIGNAL Anode         : STD_LOGIC_VECTOR (3 DOWNTO 0);
    SIGNAL Zero_Flag     : STD_LOGIC;
    SIGNAL Overflow_Flag : STD_LOGIC;
    SIGNAL Negative_Flag : STD_LOGIC;

BEGIN

    -- Instantiate the Unit Under Test (UUT)
    uut: MAIN PORT MAP (
        Clk           => Clk,
        Reset         => Reset,
        Dis_7Seg      => Dis_7Seg,
        LED_Output    => LED_Output,
        Anode         => Anode,
        Zero_Flag     => Zero_Flag,
        Overflow_Flag => Overflow_Flag,
        Negative_Flag => Negative_Flag
    );

    -- Clock process definition
process begin
                          Clk <= '1';
                          wait for 5 ns;
                          Clk <='0';
                          wait for 5 ns;
                      end process;

-- Stimulus process
PROCESS BEGIN
    -- Assert reset initially
    Reset <= '1';
    WAIT FOR 20 ns;

    -- Deassert reset and begin normal operation
    Reset <= '0';

    -- Let simulation run
    WAIT FOR 500 ns;

    -- Optional second reset
    Reset <= '1';
    WAIT FOR 5 ns;
    Reset <= '0';

    WAIT FOR 300 ns;

    -- End simulation
    WAIT;
END PROCESS;


END behavior;
