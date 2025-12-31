----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 03/11/2025 02:07:24 PM
-- Design Name: 
-- Module Name: TB_Multiplier_2 - Behavioral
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

entity TB_Multiplier_2 is
--  Port ( );
end TB_Multiplier_2;

architecture Behavioral of TB_Multiplier_2 is
component Multiplier_2
 Port( 
            RegA : in STD_LOGIC_VECTOR (3 downto 0);
            RegB : in STD_LOGIC_VECTOR (3 downto 0);
            Output : out STD_LOGIC_VECTOR (3 downto 0);
            Overflow : out STD_LOGIC;
            Zero : out STD_LOGIC;
            Negative: out STD_LOGIC
 );
end component;

signal a, b : STD_LOGIC_VECTOR(3 downto 0);
signal y : STD_LOGIC_VECTOR(3 downto 0);
signal z : std_logic;

begin

UUT : Multiplier_2 PORT MAP (
RegA => a,
RegB => b,
Zero => z,
Output => y

);
process
begin

 A<="0000";
 B<="0000";
 wait for 100ns;
 
 B<="0001";
 wait for 100ns;
 
 A<="0001";
 wait for 100ns;
 
 B<="0011";
 wait for 100ns;
 
 A<="0011";
 wait;
 
end process;

end Behavioral;