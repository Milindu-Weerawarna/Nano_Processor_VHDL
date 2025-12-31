LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;

ENTITY TB_Mux_2_way_3bit IS
END TB_Mux_2_way_3bit;

ARCHITECTURE behavior OF TB_Mux_2_way_3bit IS

    -- Component Declaration
    COMPONENT Mux_2_way_3_bit
        PORT(
            Incremented_addr : IN STD_LOGIC_VECTOR(2 DOWNTO 0);
            Jump_to_addr     : IN STD_LOGIC_VECTOR(2 DOWNTO 0);
            Jump_flag        : IN STD_LOGIC;
            Out_addr         : OUT STD_LOGIC_VECTOR(2 DOWNTO 0)
        );
    END COMPONENT;

    -- Signals for inputs and output
    SIGNAL Incremented_addr : STD_LOGIC_VECTOR(2 DOWNTO 0) := (OTHERS => '0');
    SIGNAL Jump_to_addr     : STD_LOGIC_VECTOR(2 DOWNTO 0) := (OTHERS => '0');
    SIGNAL Jump_flag        : STD_LOGIC := '0';
    SIGNAL Out_addr         : STD_LOGIC_VECTOR(2 DOWNTO 0);

BEGIN

    -- Instantiate the Unit Under Test (UUT)
    uut: Mux_2_way_3_bit PORT MAP (
        Incremented_addr => Incremented_addr,
        Jump_to_addr     => Jump_to_addr,
        Jump_flag        => Jump_flag,
        Out_addr         => Out_addr
    );

    -- Stimulus Process
    stim_proc: PROCESS
    BEGIN
        -- Test 1: Jump_flag = 0, select Incremented_addr
        Incremented_addr <= "001";
        Jump_to_addr <= "111";
        Jump_flag <= '0';
        WAIT FOR 100 ns;
        
        -- Test 2: Jump_flag = 1, select Jump_to_addr
        Jump_flag <= '1';
        WAIT FOR 100 ns;

        -- Test 3: Change Incremented_addr and Jump_to_addr, Jump_flag = 0
        Incremented_addr <= "101";
        Jump_to_addr <= "010";
        Jump_flag <= '0';
        WAIT FOR 100 ns;

        -- Test 4: Jump_flag = 1
        Jump_flag <= '1';
        WAIT FOR 100 ns;

        -- Test 5: Both inputs same, flag toggled
        Incremented_addr <= "011";
        Jump_to_addr <= "011";
        Jump_flag <= '0';
        WAIT FOR 100 ns;
        Jump_flag <= '1';
        WAIT FOR 100 ns;

        -- End simulation
        WAIT;
    END PROCESS;

END behavior;
