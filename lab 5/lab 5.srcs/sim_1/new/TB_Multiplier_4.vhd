----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 03/12/2025 12:17:42 AM
-- Design Name: 
-- Module Name: TB_Multiplier_4 - Behavioral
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

entity TB_Multiplier_4 is
--  Port ( );
end TB_Multiplier_4;

architecture Behavioral of TB_Multiplier_4 is
COMPONENT Multiplier_4
    PORT( A : in STD_LOGIC_VECTOR (3 downto 0);
          B : in STD_LOGIC_VECTOR (3 downto 0);
          Y : out STD_LOGIC_VECTOR (7 downto 0));
END COMPONENT;  
SIGNAL A : std_logic_vector(3 downto 0);
SIGNAL B : std_logic_vector(3 downto 0);
SIGNAL Y : std_logic_vector(7 downto 0);

begin
UUT : Multiplier_4 PORT MAP (
A => A,
B => B,
Y => Y
);
process
begin
        -- Test Case 1: 3 * 2 = 6
A <= "0011";  -- 3
B <= "0010";  -- 2
wait for 100 ns;

-- Test Case 2: 7 * 5 = 35
A <= "0111";  -- 7
B <= "0101";  -- 5
wait for 100 ns;

-- Test Case 3: 15 * 15 = 225
A <= "1111";  -- 15
B <= "1111";  -- 15
wait for 100 ns;

-- Test Case 4: 8 * 9 = 72
A <= "1000";  -- 8
B <= "1001";  -- 9
wait for 100 ns;

-- Test Case 5: 0 * 13 = 0
A <= "0000";  -- 0
B <= "1101";  -- 13
wait for 100 ns;

-- Test Case 6: 8 * 8 = 64
A <= "1000";  -- 13
B <= "1000";  -- 0
wait for 100 ns;

-- End Simulation
wait;

end process;
end Behavioral;
