LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;

ENTITY TB_MAIN IS
END TB_MAIN;

ARCHITECTURE behavior OF TB_MAIN IS

    -- Component Declaration for the Unit Under Test (UUT)
    COMPONENT MAIN
        PORT(
            Clk           : IN  STD_LOGIC;
            Reset         : IN  STD_LOGIC;
            Dis_7Seg      : OUT STD_LOGIC_VECTOR (6 DOWNTO 0);
            LED_Output    : OUT STD_LOGIC_VECTOR (3 DOWNTO 0);
            Anode         : OUT STD_LOGIC_VECTOR (3 DOWNTO 0);
            Zero_Flag     : OUT STD_LOGIC;
            Overflow_Flag : OUT STD_LOGIC;
            Negative_Flag : OUT STD_LOGIC;
            Equal         : OUT STD_LOGIC;
            Greater       : OUT STD_LOGIC;
            Lesser        : OUT STD_LOGIC
        );
    END COMPONENT;

    -- Testbench signals
    SIGNAL Clk_tb           : STD_LOGIC := '0';
    SIGNAL Reset_tb         : STD_LOGIC := '0';
    SIGNAL Dis_7Seg_tb      : STD_LOGIC_VECTOR (6 DOWNTO 0);
    SIGNAL LED_Output_tb    : STD_LOGIC_VECTOR (3 DOWNTO 0);
    SIGNAL Anode_tb         : STD_LOGIC_VECTOR (3 DOWNTO 0);
    SIGNAL Zero_Flag_tb     : STD_LOGIC;
    SIGNAL Overflow_Flag_tb : STD_LOGIC;
    SIGNAL Negative_Flag_tb : STD_LOGIC;
    SIGNAL Equal_tb         : STD_LOGIC;
    SIGNAL Greater_tb       : STD_LOGIC;
    SIGNAL Lesser_tb        : STD_LOGIC;

BEGIN

    -- Instantiate the Unit Under Test (UUT)
    uut: MAIN PORT MAP (
        Clk           => Clk_tb,
        Reset         => Reset_tb,
        Dis_7Seg      => Dis_7Seg_tb,
        LED_Output    => LED_Output_tb,
        Anode         => Anode_tb,
        Zero_Flag     => Zero_Flag_tb,
        Overflow_Flag => Overflow_Flag_tb,
        Negative_Flag => Negative_Flag_tb,
        Equal         => Equal_tb,
        Greater       => Greater_tb,
        Lesser        => Lesser_tb
    );

    -- Clock generation
    Clk_Process : PROCESS
    BEGIN
            Clk_tb <= '0';
            WAIT FOR 10 ns;
            Clk_tb <= '1';
            WAIT FOR 10 ns;
    END PROCESS;

    -- Stimulus process
    Stim_Proc: PROCESS
    BEGIN
        -- Apply reset for a short period
        Reset_tb <= '1';
        WAIT FOR 10 ns;
        Reset_tb <= '0';
            
        
        -- Let it run
        WAIT FOR 400ns;
        
        Reset_tb <= '1';
        WAIT FOR 10ns;
        
        Reset_tb <= '0';
                    
                
                -- Let it run
                WAIT FOR 100ns;

        -- Stop simulation
        WAIT;
    END PROCESS;

END behavior;
