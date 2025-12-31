----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 05/14/2025 10:13:10 PM
-- Design Name: 
-- Module Name: TB_Adder_3bits - Behavioral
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

entity TB_Adder_3bits is
--  Port ( );
end TB_Adder_3bits;

architecture Behavioral of TB_Adder_3bits is
COMPONENT Adder_3_Bit
    Port ( Input : in STD_LOGIC_VECTOR (2 downto 0);
           Output : out STD_LOGIC_VECTOR (2 downto 0)
          );
END COMPONENT;

SIGNAL A, B: STD_LOGIC_VECTOR (2 downto 0);

begin
    UUT: Adder_3_Bit
        port map (Input => A,
                  Output => B);
                  
process begin
                     A <= "000";
                     wait for 100 ns;
                  
                     A <= "001";
                     wait for 100 ns;
                     
                     A <= "010";
                     wait for 100 ns;
                     
                     A <= "011";
                     wait for 100 ns;
                     
                     A <= "100";
                     wait for 100 ns;
                     
                     A <= "101";
                     wait for 100 ns;
                     
                     A <= "110";
                     wait for 100 ns;
                     
                     A <= "111";
                     wait;
                     
end process; 


end Behavioral;
