

LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;
ENTITY Program_Counter_3_bits IS
	PORT (
		In_Address  : IN  STD_LOGIC_VECTOR (2 DOWNTO 0);
		Reset       : IN  STD_LOGIC;
		Clk         : IN  STD_LOGIC;
		Out_Address : OUT STD_LOGIC_VECTOR (2 DOWNTO 0) := "000");
END Program_Counter_3_bits;

ARCHITECTURE Behavioral OF Program_Counter_3_bits IS
BEGIN
	PROCESS (Clk, Reset)
	BEGIN
		IF Reset = '1' THEN
			Out_Address <= "000";
		ELSIF rising_edge(Clk) THEN
			Out_Address <= In_Address;
		END IF;
	END PROCESS;
END Behavioral;