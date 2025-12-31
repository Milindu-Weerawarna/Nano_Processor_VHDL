----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 03/12/2025 12:16:09 AM
-- Design Name: 
-- Module Name: TB_Multiplier - Behavioral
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

entity TB_Multiplier is
--  Port ( );
end TB_Multiplier;

architecture Behavioral of TB_Multiplier is
COMPONENT Multiplier
    PORT( A : in STD_LOGIC_VECTOR (1 downto 0);
          B : in STD_LOGIC_VECTOR (1 downto 0);
          Y : out STD_LOGIC_VECTOR (3 downto 0));
END COMPONENT;  
SIGNAL A : std_logic_vector(1 downto 0);
SIGNAL B : std_logic_vector(1 downto 0);
SIGNAL Y : std_logic_vector(3 downto 0);

begin
UUT : Multiplier PORT MAP (
A => A,
B => B,
Y => Y
);
process
begin


 -- Test case 1: 11 * 10 = 0110
A <= "11";  -- 3
B <= "10";  -- 2
WAIT FOR 100 ns;

-- Test case 2: 10 * 10 = 0100
A <= "10";  -- 2
B <= "10";  -- 2
WAIT FOR 100 ns;

-- Test case 3: 01 * 10 = 0010
A <= "01";  -- 1
B <= "10";  -- 2
WAIT FOR 100 ns;

-- Test case 4: 11 * 11 = 1001
A <= "11";  -- 3
B <= "11";  -- 3
WAIT FOR 100 ns;

-- Test case 5: 10 * 01 = 0010
A <= "10";  -- 2
B <= "01";  -- 1
WAIT FOR 100 ns;

WAIT; -- Stop simulation

end process;
end Behavioral;
