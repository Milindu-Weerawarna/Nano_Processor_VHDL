----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 05/16/2025 11:02:51 AM
-- Design Name: 
-- Module Name: TB_Program_ROM - Behavioral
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

entity TB_Program_ROM is
--  Port ( );
end TB_Program_ROM;

architecture Behavioral of TB_Program_ROM is
COMPONENT Program_ROM
        Port ( Address : in STD_LOGIC_VECTOR (2 downto 0);
       Intruction_Code : out STD_LOGIC_VECTOR (11 downto 0));
END COMPONENT;

SIGNAL address: STD_LOGIC_VECTOR (2 downto 0);
SIGNAL intruction_code: STD_LOGIC_VECTOR (11 downto 0);

begin
    UUT: Program_ROM
        port map (Address => address,
                  Intruction_Code => intruction_code);
                  
    process begin
                   address<="000";
                   wait for 100ns;
                   address<="001";
                   wait for 100ns;
                  
                   address<="010";
                   wait for 100ns;
                  
                   address<="011";
                   wait for 100ns;
                  
                   address<="100";
                   wait for 100ns;
                  
                   address<="101";
                   wait for 100ns;
                  
                   address<="110";
                   wait for 100ns;
                  
                   address<="111";
                   wait ;
    end process;


end Behavioral;
