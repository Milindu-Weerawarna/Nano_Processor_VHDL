LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;
ENTITY MAIN IS
	PORT (
		Clk           : IN STD_LOGIC;
		Reset         : IN STD_LOGIC;
		Dis_7Seg      : OUT STD_LOGIC_VECTOR (6 DOWNTO 0);
		LED_Output    : OUT STD_LOGIC_VECTOR (3 downto 0);
		Anode         : OUT STD_LOGIC_VECTOR (3 downto 0);
		Zero_Flag     : OUT STD_LOGIC;
		Overflow_Flag : OUT STD_LOGIC;
		Negative_Flag : OUT STD_LOGIC;
		Equal         : OUT STD_LOGIC;
        Greater       : OUT STD_LOGIC;
        Lesser        : OUT STD_LOGIC
	);
END MAIN;

ARCHITECTURE Behavioral OF MAIN IS
	COMPONENT Nano_Processor
	PORT (
        Clk           : IN  STD_LOGIC;
        Reset         : IN  STD_LOGIC;
        Display       : OUT STD_LOGIC_VECTOR (3 DOWNTO 0);
        Zero_Flag     : OUT STD_LOGIC;
        Overflow_Flag : OUT STD_LOGIC;
        Negative_Flag : OUT STD_LOGIC;
        Equal         : OUT STD_LOGIC;
        Greater       : OUT STD_LOGIC;
        Lesser        : OUT STD_LOGIC
    );
	END COMPONENT;
	COMPONENT Clock
		PORT (
			Clk_in  : IN STD_LOGIC;
			Clk_out : OUT STD_LOGIC
		);
	END COMPONENT;
	COMPONENT LUT_16_7
		PORT (
			address : IN STD_LOGIC_VECTOR (3 DOWNTO 0);
			data    : OUT STD_LOGIC_VECTOR (6 DOWNTO 0)
		);
	END COMPONENT;
	SIGNAL Clk_Signal : STD_LOGIC;
	SIGNAL Display    : STD_LOGIC_VECTOR (3 DOWNTO 0);
BEGIN
	Slow_Clock : Clock
	PORT MAP(
		Clk_in  => Clk,
		Clk_out => Clk_Signal
	);
	NP : Nano_Processor
	PORT MAP(
		Clk           => Clk_Signal,
		Reset         => Reset,
		Display       => Display,
		Zero_Flag     => Zero_Flag,
		Negative_Flag => Negative_Flag,
		Overflow_Flag => Overflow_Flag,
		Equal  => Equal,
        Greater => Greater,
        Lesser  => Lesser
	);
	Seven_Seg_Display : LUT_16_7
	PORT MAP(
		address => Display,
		data    => Dis_7Seg
	);
	
	LED_Output <= Display;
	Anode <= "1110";
    
END Behavioral;