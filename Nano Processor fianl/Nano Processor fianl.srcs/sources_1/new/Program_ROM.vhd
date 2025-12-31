
LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;
USE ieee.numeric_std.ALL;

ENTITY Program_ROM IS
	PORT (
		Address : IN STD_LOGIC_VECTOR (2 DOWNTO 0);
		Intruction_Code : OUT STD_LOGIC_VECTOR (11 DOWNTO 0)
	);
END Program_ROM;

ARCHITECTURE Behavioral OF Program_ROM IS
	TYPE rom_type IS ARRAY (0 TO 7) OF std_logic_vector(11 DOWNTO 0);

	SIGNAL prosseser_ROM : rom_type := (
		--ROM 1
		"100010000101", -- MOVI R1,4 R1 <- 4 0
		"100100000001", -- MOVI R2,1 R2 <- 1 1
		"010100000000", -- NEG R2 R2 <- -1 2
		"000010100000", -- ADD R1,R2 R1 <- R2 + R1 3
		"110010000111", -- JZR R1,7 4
		"001110010000", -- ADD R7,R1 R7 <- R7 + R1 5
		"110000000011", -- JZR R0,3 6
	"110000000111"); -- JZR R0,7
 
	SIGNAL prosseser_ROM2 : rom_type := (
		--ROM 2
		"100010000001", --MOV R1, 1
		"010010000000", --NEG R1
		"101110000111", --MOV R7, 7
		"001110010000", --ADD R7, R1
		"110000000011", --JZR R0, 3
		"000000000000", 
		"000000000000", 
		"000000000000"
	);
 
	SIGNAL prosseser_ROM3 : rom_type := (
		"100010111111", -- MOVI R1,15
		"100101000000", -- MOVI R2,0
		"010010000000", -- NEG R2
		"000111010000", -- ADD R3, R2
		"110111000110", -- JZR R3,6
		"001111000001", -- ADD R7, R3
		"110000000000", -- JZR R0,0
		"101110111111" -- MOVI R7,15
	);
	
        SIGNAL prosseser_ROM4 : rom_type := (
                --ROM 1
                "100010000001", -- MOVI R1, 1
                "100100000010", -- MOVI R2, 2
                "001110010000", -- ADD R7, R1
                "001110100000", -- ADD R7, R2
                "000010100000", -- ADD R1, R2
                "001110010000", -- ADD R7, R1
                "110000000110", -- JZR R0, 0
                "000000000000"); -- NULL

 
BEGIN
	Intruction_Code <= prosseser_ROM4(to_integer(unsigned(Address)));
END Behavioral;