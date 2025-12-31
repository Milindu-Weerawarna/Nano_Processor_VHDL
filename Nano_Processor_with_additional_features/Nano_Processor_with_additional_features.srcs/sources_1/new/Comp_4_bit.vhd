

LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;
ENTITY Comp_4_bit IS
	PORT (
		num1    : IN  STD_LOGIC_VECTOR (3 DOWNTO 0);
		num2    : IN  STD_LOGIC_VECTOR (3 DOWNTO 0);
		En      : IN  STD_LOGIC;
		equal   : OUT STD_LOGIC;
		greater : OUT STD_LOGIC;
		lesser  : OUT STD_LOGIC);
END Comp_4_bit;

ARCHITECTURE Behavioral OF Comp_4_bit IS
	COMPONENT Comp_1_bit IS
		PORT (
			num1    : IN  STD_LOGIC;
			num2    : IN  STD_LOGIC;
			EN      : IN  STD_LOGIC;
			equal   : OUT STD_LOGIC;
			greater : OUT STD_LOGIC;
			lesser  : OUT STD_LOGIC);
	END COMPONENT;
		
SIGNAL E_3, G_3, L_3, E_2, G_2, L_2, E_1, G_1, L_1, E_0, G_0, L_0, e, g, l : STD_LOGIC;

BEGIN
	Comp_1_bit_MSB : Comp_1_bit
	PORT MAP(
		num1    => num1(3),
		num2    => num2(3),
		EN      => EN,
		equal   => E_3,
		greater => G_3,
		lesser  => L_3);
		
	Comp_1_bit_2 : Comp_1_bit
	PORT MAP(
		num1    => num1(2),
		num2    => num2(2),
		EN      => E_3,
		equal   => E_2,
		greater => G_2,
		lesser  => L_2);
		
	Comp_1_bit_1 : Comp_1_bit
	PORT MAP(
		num1    => num1(1),
		num2    => num2(1),
		EN      => E_2,
		equal   => E_1,
		greater => G_1,
		lesser  => L_1);
		
	Comp_1_bit_LSB : Comp_1_bit
	PORT MAP(
		num1    => num1(0),
		num2    => num2(0),
		EN      => E_1,
		equal   => E_0,
		greater => G_0,
		lesser  => L_0);
		
	e <= E_0;
	g <= G_3 OR G_2 OR G_1 OR G_0;
	l <= L_3 OR L_2 OR L_1 OR L_0;
	
	PROCESS (num1, num2, EN, e, g, l) BEGIN
		IF (num1(3) = '1' AND num2(3) = '0') THEN
			equal <= '0';
			greater <= '0';
			lesser <= EN;
		ELSIF (num1(3) = '0' AND num2(3) = '1') THEN
			equal <= '0';
			greater <= EN;
			lesser <= '0';
		ELSE
			equal <= e;
			greater <= g;
			lesser <= l;
		END IF;
	END PROCESS;
	
END Behavioral;