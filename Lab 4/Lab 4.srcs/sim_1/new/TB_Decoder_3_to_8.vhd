----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 03/04/2025 02:22:48 PM
-- Design Name: 
-- Module Name: TB_Decoder_3_to_8 - Behavioral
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

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity TB_Decoder_3_to_8 is
--  Port ( );
end TB_Decoder_3_to_8;

architecture Behavioral of TB_Decoder_3_to_8 is

COMPONENT Decoder_3_to_8
Port (
    I : IN std_logic_vector(2 downto 0);
    EN : in STD_LOGIC;
    Y : OUT std_logic_vector(7 downto 0)
);
END COMPONENT;
SIGNAL I : std_logic_vector(2 downto 0);
SIGNAL EN : std_logic;
SIGNAL Y : std_logic_vector(7 downto 0);
begin
    uut: Decoder_3_to_8 PORT MAP (
    I => I,
    EN => EN,
    Y => Y
    );
    
process

begin

-- hold reset state for 100 ns.
--Registration number - 230699E- 111 000 010 100 101 011
I <= "011";
EN <= '1';
wait for 100 ns;
I <= "101";
wait for 100 ns;
I <= "100";
--Inputed random numbers
wait for 100 ns;
I <= "000";
wait for 100 ns;
I <= "001";
wait for 100 ns;
I <= "111";
wait for 100 ns;
I <= "100";
I <= "000";
EN <= '0';
wait for 100 ns;
I <= "001";
wait for 100 ns;
I <= "010";
wait for 100 ns;
I <= "011";
wait for 100 ns;
I <= "100";
wait for 100 ns;
I <= "101";
wait;
end process;


end Behavioral;
