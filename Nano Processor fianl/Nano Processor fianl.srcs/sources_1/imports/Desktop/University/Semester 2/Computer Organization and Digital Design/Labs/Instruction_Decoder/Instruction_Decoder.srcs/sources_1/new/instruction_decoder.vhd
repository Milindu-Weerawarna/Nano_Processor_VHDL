LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;

ENTITY Instruction_Decoder IS
	PORT (
		Instruction_Code : IN  STD_LOGIC_VECTOR(11 DOWNTO 0);
		Operation        : OUT STD_LOGIC_VECTOR(1 DOWNTO 0);
		Register_Enabler : OUT STD_LOGIC_VECTOR(2 DOWNTO 0);
		Add_Sub_Select   : OUT STD_LOGIC;
		Load_Selecter    : OUT STD_LOGIC;
		Immediate_Value  : OUT STD_LOGIC_VECTOR(3 DOWNTO 0);
		RegA_Address     : OUT STD_LOGIC_VECTOR(2 DOWNTO 0);
		RegB_Address     : OUT STD_LOGIC_VECTOR(2 DOWNTO 0);
		Jump_Address     : OUT STD_LOGIC_VECTOR(2 DOWNTO 0)
	);
END Instruction_Decoder;

ARCHITECTURE Behavioral OF Instruction_Decoder IS

SIGNAL N: STD_LOGIC;

BEGIN
	PROCESS (instruction_code) IS BEGIN

		Operation <= Instruction_Code(11 DOWNTO 10);
		Immediate_Value <= Instruction_Code(3 DOWNTO 0);
		RegA_Address <= Instruction_Code(6 DOWNTO 4);
		RegB_Address <= Instruction_Code(9 DOWNTO 7);
		Jump_Address <= Instruction_Code(2 DOWNTO 0);
		Add_Sub_Select <= Instruction_Code(10);
		Load_Selecter <= NOT (Instruction_Code(11));
		
        
        IF (Instruction_Code(11 DOWNTO 10) = "11") THEN
            Register_Enabler <= "000";
        ELSE
            Register_Enabler <= Instruction_Code(9 DOWNTO 7);
        END IF;


	END PROCESS;
END Behavioral;