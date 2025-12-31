

LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;
ENTITY Add_Sub_Unit IS
	PORT (
		RegA     : IN  STD_LOGIC_VECTOR (3 DOWNTO 0);
		RegB     : IN  STD_LOGIC_VECTOR (3 DOWNTO 0);
		Sel      : IN  STD_LOGIC;
		Output   : OUT STD_LOGIC_VECTOR (3 DOWNTO 0);
		Overflow : OUT STD_LOGIC;
		Zero     : OUT STD_LOGIC;
		Negative : OUT STD_LOGIC
	);
END Add_Sub_Unit;

ARCHITECTURE Behavioral OF Add_Sub_Unit IS

	COMPONENT FA
		PORT (
			A     : IN  STD_LOGIC;
			B     : IN  STD_LOGIC;
			C_in  : IN  STD_LOGIC;
			S     : OUT STD_LOGIC;
			C_out : OUT STD_LOGIC);
	END COMPONENT;
	SIGNAL BM, OutSum : STD_LOGIC_VECTOR(3 DOWNTO 0);
	SIGNAL C1, C2, C3, C4 : STD_LOGIC;
BEGIN

	BM(0) <= RegB(0) XOR Sel;
	BM(1) <= RegB(1) XOR Sel;
	BM(2) <= RegB(2) XOR Sel;
	BM(3) <= RegB(3) XOR Sel;

	FA_0 : FA
	PORT MAP(
		A     => RegA(0),
		B     => BM(0),
		C_in  => Sel,
		S     => OutSum(0),
		C_out => C1
	);

	FA_1 : FA
	PORT MAP(
		A     => RegA(1),
		B     => BM(1),
		C_in  => C1,
		S     => OutSum(1),
		C_out => C2
	);

	FA_2 : FA
	PORT MAP(
		A     => RegA(2),
		B     => BM(2),
		C_in  => C2,
		S     => OutSum(2),
		C_out => C3
	);

	FA_3 : FA
	PORT MAP(
		A     => RegA(3),
		B     => BM(3),
		C_in  => C3,
		S     => OutSum(3),
		C_out => C4
	);

	Output <= OutSum;
	OverFlow <= C4 XOR C3;
	Negative <= OutSum(3);
	Zero <= NOT (OutSum(0) OR OutSum(1) OR OutSum(2) OR OutSum(3));

END Behavioral;