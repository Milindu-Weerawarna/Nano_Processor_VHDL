----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 04/22/2025 09:07:27 AM
-- Design Name: 
-- Module Name: Program_ROM - Behavioral
-- Project Name: 
-- Target Devices: 
-- Tool Versions: 
-- Description: 
-- 
-- Dependencies: 
-- 
-- Revision:
-- Revision 0.01 - File Created
-- Additional Comments:
-- 
----------------------------------------------------------------------------------


library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use ieee.numeric_std.all; 

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity Program_ROM is
    Port ( Address : in STD_LOGIC_VECTOR (2 downto 0);
           Instruction_Code : out STD_LOGIC_VECTOR (12 downto 0));
end Program_ROM;

architecture Behavioral of Program_ROM is
type rom_type is array (0 to 7) of std_logic_vector(12 downto 0);

signal prosseser_ROM : rom_type := (
    "0000010000100", -- MOVI R1,  4   (000100) 0
    "0000100000001", -- MOVI R2,  1   (000001)1
    "0101100000000", -- NEG  R2       (R2 = -1)2
    "0010010100000", -- ADD  R1, R2   (R1 = R1 + R2)3
    "1100010000111", -- JZR  R1, 7 4
    "0011110010000", -- ADD  R7, R1
    "1100000000011", -- JZR  R0, 3
    "1100000000111"  -- JZR  R0, 7
); 


signal prosseser_ROM2 : rom_type := (
    "0001110000011", -- MOVI R7, 3   (000100) 0
    "0000010000010", -- MOVI R1, 2   (000001)1
    "1001110010000", -- MUL R7, R1       (R2 = -1)2
    "0111110010000", -- SUB R7, R1   (R1 = R1 + R2)3
    "1011110010000", -- COMP R7, R1
    "1100000000010", -- JZR R0, 2
    "1110000000011", 
    "1110000000111"  
);

SIGNAL prosseser_ROM3 : rom_type := (
		"0001110000011", -- MOVI R7, 3 
		"0000010000010", -- MOVI R1, 2 
		"1001110010000", -- MUL  R7, R1
		"0111110010000", -- SUB  R7, R1
		"1011110010000", -- COMP R7, R1
		"0101110000000", -- NEG  R7
		"0011110010000", -- ADD  R7, R1
		"1100000000111"  -- JMP R0, 7
	);

 
                                      
begin
    Instruction_Code <= prosseser_ROM3(to_integer(unsigned(Address)));
end Behavioral;
