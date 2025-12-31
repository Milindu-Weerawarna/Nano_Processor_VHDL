----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 03/04/2025 03:01:36 PM
-- Design Name: 
-- Module Name: TB_Mux_8_to_1 - Behavioral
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

entity TB_Mux_8_to_1 is
--  Port ( );
end TB_Mux_8_to_1;

architecture Behavioral of TB_Mux_8_to_1 is
COMPONENT Mux_8_to_1
Port ( S : in STD_LOGIC_VECTOR (2 downto 0);
    D : in STD_LOGIC_VECTOR (7 downto 0);
    EN : in STD_LOGIC;
    Y : out STD_LOGIC
);
END COMPONENT;
SIGNAL S : std_logic_vector(2 downto 0);
SIGNAL D : std_logic_vector(7 downto 0);
SIGNAL EN : std_logic;
SIGNAL Y : std_logic;
begin
UUT : Mux_8_to_1 PORT MAP (
D => D,
S => S,
EN => EN,
Y => Y
);
process
begin


-- hold reset state for 100 ns.
--230699= 111 000 010 100 101 011
D <= "11100001"; --selected using last 8 digits of binary number of 230699
S <= "011";
EN <= '1';
wait for 100 ns;
D <= "00101011"; --selected using first 8 digits of binary number of 230699
S <= "101";
wait for 100 ns;
D <= "00001000"; --Random inputs according to truth table
S <= "011";
wait for 100 ns;
D <= "00010000";
S <= "100";
wait for 100 ns;
D <= "00100000";
S <= "101";
wait for 100 ns;
D <= "01000000";
S <= "110";
wait for 100 ns;
D <= "10000000";
S <= "111";
wait for 100 ns;
D <= "00000001";
S <= "000";
wait for 100 ns;
D <= "00000001";
EN <= '0';
S <= "000";
wait for 100 ns;
D <= "00000001";
S <= "010";
wait;
end process;
end Behavioral;
